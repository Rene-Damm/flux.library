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

module System::Enumerable::Selection
{
	features Types
	{
		private type Element = Object;
		private type Key = Object;
		private type Value = Object;
		private type Predicate = Element -> Boolean;
	}

	features Methods
	{
		[ Description( "Return the first element that the given v:Enumerable yields." ) ]
		method First< Element >( Enumerable< Element > ) : Element
			requires Enumerable.HasElements
		{
			loop
			{
				return Enumerable.Elements!;
			}
		}
		
		[ Description( "Optimization for array-style collections.  Simply returns the element "
					   "at index 0." ) ]
		method First< Element >( ArrayedCollection< Element > ) : Element
			requires ArrayedCollection.IsValidKey( 0 )
		{
			return ArrayedCollection[ 0 ];
		}
		
		method Second< Element >( Enumerable< Element > ) : Element
			requires !Collection.IsEmpty
		{
			local N := 0;
			loop
			{
				local Result := Collection.Elements!;
				++ N;
				
				if ( N == 2 )
					return Result;
			}
			
			////TODO: throw exception
		}
		
		method Second< Object >( AssociativeCollection< Integer, Object > ) : Object
			requires AssociativeCollection.IsValidKey( 1 )
		{
			return AssociativeCollection[ 1 ];
		}
		
		////TODO
		method Third< Object >( Collection< Integer, Object > ) : Object
		{
		}

		[ Description( "Yield all elements for which the given v:Predicate is v:True." ) ]
		iterator Select!< Element >( once Enumerable< Element >, once Predicate ) : Element
		{
			loop
			{
				local Element := Enumerable.Elements!;
				if ( Predicate( Element ) )
					yield Element;
			}
		}

		iterator SelectEveryNth!< Element >( once Enumerable< Element >, once Step : Integer ) : Element
		{
			loop
			{
				local N := 0.Up!;

				local Current := Enumerable.Elements!;
				if ( N % Step == 0 )
					yield Current;
			}
		}

		[ Description( "Return the first element for which the given v:Predicate is v:True or return nothing "
					   "if no element satisfies the v:Predicate." ) ]
		method SelectFirst< Element >( Enumerable< Element >, Predicate ) : Optional< Element >
		{
			loop
			{
				local Element := Enumerable.Elements!;
				
				if ( Element.Predicate )
					return Element;
			}
			
			return Nothing;
		}

		[ Description( "Return the last element for which the given v:Predicate is v:True or return nothing "
					   "if no element satisfies the v:Predicate." ) ]
		method SelectLast< Element >( Enumerable< Element >, Predicate ) : Optional< Element >
		{
			local result : Optional< Element > = Nothing;
			
			loop
			{
				local Element := Enumerable.Elements!;
				
				if ( Element.Predicate )
					result = Element;
			}

			return result;
		}

		[ Description( "Optimization for enumerations that can be iterated over backwards.  This avoids having to always iterate "
					   "over all elements in the enumeration." ) ]
		method SelectLast< Element >( BackwardsEnumerable< Element >, Predicate ) : Optional< Element >
		{
			return SelectFirst( BackwardsEnumerable.Backwards, Predicate );
		}
	}
}