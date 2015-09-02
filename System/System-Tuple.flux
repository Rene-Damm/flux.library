[ Description( "Types and functions for working with heterogeneous collections of objects (tuples)." ) ]
[ Copyright( "Copyright (C) 2012-2014 Rene Damm" ]
[ Author( "Rene Damm" ) ]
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

module System::Tuple
{
	features Types
	{
		[ Description( "Supertype of all tuples." ) ]
		type Tuple = ( Object, Object, ... );
		
		[ Description( "Add abstract supertypes to the tuple type to integrate it with the collections framework." ) ]
		extend type Tuple :   InvariableSizeCollection< Object >
							& SequentiallyIndexedCollection< Integer, Object >;
							
		[ Description( "A pair is a tuple of two elements." ) ]
		type Pair< A : Object, B : Object > = ( A, B );
		
		[ Description( "A triple is a tuple of three elements." ) ]
		type Triple< A : Object, B : Object, C : Object > = ( A, B, C );
		
		type Quadruple< A : Object, B : Object, C : Object, D : Object > = ( A, B, C, D );
	}
	
	features Fields
	{
		[ Description( "" ) ]
		[ Note( "This is never less than two, i.e. there are no empty tuples and no 'tuples' of a single element." ) ]
		external field Size( Tuple ) : NonNegative< Integer >
			invariant Tuple.Size != 0 && Tuple.Size != 1;
	}

	features Methods
	{
		features Operators
		{
			final external method \[]( Tuple, Index : NonNegative< Integer > ) : Object;
		}
	}
}
