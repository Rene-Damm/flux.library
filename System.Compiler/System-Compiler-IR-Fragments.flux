[ Description( "IR support for partial and continuous compilation." )
  Copyright( "Copyright (C) 2014 Rene Damm"
  Author( "Rene Damm" ) 
  License( "Permission is hereby granted, free of charge, to any person obtaining a copy of this software "
		   "and associated documentation files (the \"Software\"), to deal in the Software without restriction, "
		   "including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, "
		   "and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, "
		   "subject to the following conditions:\n"
		   "\n"
		   "The above copyright notice and this permission notice shall be included in all copies or substantial "
		   "portions of the Software.\n"
		   "\n"
           "THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
		   "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
		   "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
		   "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." )
  Details( "The idea of the fragments system is to allow both stabilization of subtrees of the IR such that they be "
           "quickly determined to not require an update but also to allow paging of such subtrees." ) ]

////keep a cache of serialized fragments on disk

module System::Compiler::IR::Fragments
{
	features Types
	{
		[ Description( "A fragment is a structured piece of IR that has a hash and an optional set of dependencies on "
		               "other fragments." ) ]
		abstract type IRFragment : Traits::Hashed< CryptographicHash >;

			////REVIEW: NO! Fragments should not be updatable like this; they should just represent data
			[ Description( "" ) ]
			extend type IRFragment : Traits::Dirtyable & Traits::Updatable;

			[ Description( "Fragments can be frozen to prevent modification." ) ]
			[ Details( "Fragments that feed into a frozen fragment need to first clone the frozen fragment or create a new "
			           "fragment. This essentially means that a new subgraph is created to route around the frozen fragment." ) ]
			extend type IRFragment : Traits::Freezable;

			[ Description( "A terminal node in a fragment graph." ) ]
			type IROutputFragment : IRFragment
				when IRFragment.Outputs.IsEmpty;

			[ Description( "A source node in a fragment graph." ) ]
			type IRInputFragment : IRFragment
				when IRFragment.Inputs.IsEmpty;

			type IRIntermediateFragment : IRFragment
				when !IRFragment.Inputs.IsEmpty && !IRFragment.Outputs.IsEmpty;

		abstract type IRFragmentCollection : Collection< IRFragment > & Traits::Dirtyable;

		abstract type IRFragmentCache< IRFragment > : Cache< IRFragment >;

			abstract type IRPersistentFragmentCache< IRFragment & Serializable > : IRFragmentCache< IRFragment >;
	}

	features Fields
	{
		////REVIEW: dirty state should not be kept on fragment
		mutable field IsDirty( IRFragment ) : Boolean;

		[ Description( "Other fragments that feed into the fragment." ) ]
		mutable field Inputs( IRFragment ) : mutable Set< IRFragment >;

		[ Description( "Fragments that the fragment feeds into." ) ]
		mutable field Outputs( IRFragment ) : mutable Set< IRFragment >;


		////REVIEW: why have this? should fragments always be set this way? if we have this, we shouldn't modify the types of existing IR nodes
		field Contents( IRFragment ) : mutable List< IRNode >;
		field Contents( IRFragment ) : mutable IRNode;////REVIEW: needs parameterization
	}

	features Methods
	{
		abstract method Update( mutable IRFragment )
			ensures IRFragment.Ouputs.All( Fragment => !Fragment.IsDirty );

		[ Description( "Before updating a fragment, make sure that all its inputs are up-to-date." ) ]
		around method Update( mutable IRFragment )
		{
			// Do nothing if fragment doesn't need update.
			if ( !IRFragment.IsDirty )
				return;

			// Make sure all input fragments are up-to-date.
			loop Update( IRFragment.Inputs! );

			// Run update.
			resend;
		}
	}
}
