[ Description( "" ) ]
[ Copyright( "Copyright (C) Rene Damm" ]
[ Author( "Rene Damm" ) 
[ License( "Permission is hereby granted, free of charge, to any person obtaining a copy of this software "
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
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

method System::Function
{
	features Types
	{
		private type Argument = Object;
		private type Result = Object;

		[ Description( "An object that holds an executable piece of code." )
		  Detail( "This is the supertype to all function types." )
		  Detail( "Functions are completely symmetric in nature &ndash; meaning that all functions have a single argument "
				  "and a single result value.  There are no exceptions from this rule." ) ]
		type Function< Argument, Result > = Argument -> Result;
		
		[ Description( "An iterator is a function that can be used to drive loops." ) ]
		type Iterator< Argument, Result > = iterator Argument -> Result;

		[ Description( "Iterators can be used as enumerations." ) ]
		extend type Iterator< Argument, Result > : Enumerable< Result >;
	}

	features Fields
	{
		////REVIEW: really? this stuff seems way to specific; may be better found on a purely reflection-oriented API; maybe runtime API
		field AST( Function ) : ASTNode;////REVIEW: not every function is created from source
		field IR( Function ) : IRNode;
		field Code( Function ) : ???;
	}
	
	features Methods
	{
		abstract method \()< Argument, Result >( Function< Argument, Result >, Argument ) : Result;

		abstract iterator method \()< Argument, Result >( Iterator< Argument, Result >, Argument ) : Result;

		sealed iterator method Elements!< Argument, Result >( Iterator< Argument, Result > ) : Result
		{
			loop
			{
				yield! Iterator( Argument );
			}
		}

		[ Description( "Concatenate two functions taking the same argument and both returning nothing." ) ]
		[ Return( "A function that first calls v:A and then v:B with the given argument." ) ]
		external method \+ < Argument >( A : Function< Argument, Nothing >, B : Function< Argument, Nothing > ) : Function< Argument, Nothing >;

		[ Description( "Concatenate two functions such that v:B is called with the result from v:A." ) ]
		external method \+ < Argument, Intermediate : Object, Result >( A : Function< Argument, Intermediate >, B : Function< Intermediate, Result > ) : Function< Argument, Result >;
	}
}
