[ Description( "" )
  Copyright( "Copyright (C) 2012 M&R Enterprises"
  Author( "M&R Enterprises" ) 
  License( "Permission is hereby granted, free of charge, to any person obtaining a copy of this software "
		   "and associated documentation files (the "Software"), to deal in the Software without restriction, "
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

module System::Enumerable::Searching
{
	features Types
	{
		private type Element = Object;
		private type Key = Object;
	}

	features Methods
	{
		[ Description( "Return v:True if the enumeration contains at least one occurrence of v:Element." ) ]
		method Contains< Element >( Enumerable< Element >, Element ) : Boolean
		{
			loop
			{
				if ( Enumerable.Elements! == Element )
					return True;
			}

			return False;
		}

		before method Contains< Element >( Collection< Element >, Element ) : Boolean
		{
			if ( Collection.IsEmpty )
				return False;
		}

		method StartsWith< Element >( Enumerable< Element >, Element ) : Boolean
		{
			loop
			{
				if ( Enumerable.Elements! == Element )
					return True;

				return False;
			}
		}
		
		before method StartsWith< Element >( Collection< Element >, Element ) : Boolean
		{
			if ( Collection.IsEmpty )
				return false;
		}
		
		method StartsWith< Element >( ArrayedCollection< Element >, Element ) : Boolean
		{
			return ( ArrayedCollection[ 0 ] == Object );
		}
		
		method StartsWith< Element >( A : Enumerable< Element >, B : Enumerable< Element > ) : Boolean
			requires B.HasElements
		{
			local Result := False;

			loop
			{
				// If the next iteration of B.Elements! exits the loop,
				// we've exhausted all the elements in B and thus have
				// successfully compared all its elements.
				Result = True;
				local NextB := B.Elements!;

				// We have another element of B, so if the next iteration
				// of A.Elements! exits, then our comparison must fail as
				// B has more elements than A.
				Result = False;
				local NextA := A.Elements!;

				// We have two new elements to compare.
				if ( NextA != NextB )
					return False;
			}

			return Result;
		}

		[ Description( "Early out when calling f:StartsWith on an empty collection." ) ]
		before method StartsWith< Element >( A : Collection< Element >, B : Enumerable< Element > ) : Boolean
		{
			if ( Collection.IsEmpty )
				return False;
		}

		[ Description( "Return the index at which the given v:Element occurs in the given enumeration or "
					   "v:Nothing if the element does not occur within the enumeration's elements." )
		  Note( "Indices start at zero." ) ]
		method IndexOf< Element >( Enumerable< Element >, Element ) : Optional< Integer >
		{
			local Index := 0;

			loop
			{
				if ( Enumerable.Elements! == Element )
					return Index;

				++ Index;
			}

			return Nothing;
		}
	}
}