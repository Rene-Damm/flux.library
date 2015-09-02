[ Description( "" ) ]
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
		   "THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
		   "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
		   "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
		   "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

module System::Enumerable
{
	features Types
	{
		[ Description( "An object that allows iterating over a sequence of objects." ) ]
		abstract type Enumerable< Object >;

			[ Description( "An enumeration that also allows objects to be enumerated in backwards order." ) ]
			abstract type BackwardsEnumerable< Object > : Enumerable< Object >;
	}

	features Fields
	{
		[ Description( "Enumeration that yields elements in reverse order." ) ]
		field Backwards< Object >( BackwardsEnumerable< Object > ) : Enumerable< Object >;
	}

	features Methods
	{
		[ Description( "Iterator that yields each element of the enumerable object in turn." ) ]
		abstract iterator Elements!< Object >( Enumerable< Object >) : Object;

		[ Description( "An alias for f:Elements!." ) ]
		method All! = Elements!;

		[ Description( "Return v:True if the given v:Enumerable yields any values." ) ]
		method HasElements< Object >( Enumerable< Object > ) : Boolean
		{
			loop ( Enumerable.Elements! )
			{
				return false;
			}

			return true;
		}

		[ Description( "Count the number of elements in the given enumeration." )
		  Returns( "The number of f:Elements! in v:Enumerable." )
		  Example( "bind( 5.UpTo!( 10 ) ).Count // " ) ]
		method Count< Object >( Enumerable< Object > ) : NonNegative< Integer >
		{
			local Count := 0;

			loop ( Enumerable.Elements! )
			{
				++ Count;
			}

			return Count;
		}

		////REVIEW: better name
		////REVIEW: is this even useful considering how loops in Flux work?
		iterator method Zip!< Object >( First : Enumerable< Object >, Second : Enumerable< Object > ) : ( Object, Object )
		{
			loop
			{
				yield return ( First!, Second! );
			}
		}
	}
}