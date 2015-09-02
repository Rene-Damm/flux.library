[ Description( "Framework for working with collections of objects." )
  Detail( "This module defines many generic types and methods that allow to work with collections in a very "
		  "" )
  Copyright( "Copyright (C) 2012-2015 Rene Damm"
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
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

module System::Collection
{
	features Types
	{
		private type Key = Object;
		private type Element = Object;

		[ Description( "An object that holds a set of element objects." )
		  Detail( "Unlike an t:Enumerable which only makes the guarantee of allowing to iterate over "
				  "a sequence of objects, a t:Collection actually contains objects and thus allows operating "
				  "on the element set as a whole." ) ]
		abstract type Collection< Element > : Enumerable< Element >;
		
			[ Description( "A collection which has a finite set of elements." ) ]
			abstract type SizableCollection< Element > : Collection< Element >;

				////REVIEW: replace with "GrowableCollection" or something?
			
				[ Description( "A collection with a size that, once allocated, cannot be changed." ) ]
				abstract type InvariableSizeCollection< Element > : SizableCollection< Element >;
						
			[ Description( "A collection that has an inherent ordering to its elements." ) ]
			abstract type SequentialCollection< Object > : Collection< Object >;
			
				[ Description( "A collection that sorts its element according to their ordering." ) ]
				abstract type SortedCollection< T : Ordered< T > > : SequentialCollection< T >;
			
			[ Description( "A collection that may contain each identical element at most once." ) ]
			abstract type UniqueCollection< Object > : Collection< Object >;

			[ Description( "A collection which is defined as the subset of another collection." ) ]
			abstract type Subcollection< Object > : Collection< Object >;

			[ Description( "A collection which is an aggregate of multiple other collections." ) ]
			abstract type AggregatedCollection< Object > : Collection< Object >;
						
			////REVIEW: problem is that almost every type of collection can be empty but this singleton cannot combine them all in
			////    one type/definition
			[ Description( "Special singleton collection type that is always empty." ) ]
			immutable object EmptyCollection< Object > :   InvariableSizeCollection< Object >
														 & UniqueAssociativeCollection< Integer, Object >
														 & SequentialCollection< Object >;
	}
	
	features Fields
	{
		[ Description( "Number of elements in the collection." ) ]
		abstract field Size( SizableCollection ) : NonNegative< Integer >;
	}
	
	features Methods
	{
		[ Description( "Return v:True if the collection does not contain any elements." ) ]
		method IsEmpty( Collection ) : Boolean
		{
			return False;
		}
		
		[ Description( "Return v:True if the f:Size of v:SizableCollection is zero." ) ]
		method IsEmpty( SizableCollection ) : Boolean
		{
			return ( SizableCollection.Size == 0 );
		}
		
		[ Description( "The t:EmptyCollection for a type is always empty." ) ]
		method IsEmpty( EmptyCollection ) : Boolean
		{
			return True;
		}

		[ Description( "Optimization for sizable collections that avoids counting and simply returns "
					   "the readily available size." ) ]
		method Count( SizableCollection ) : NonNegative< Integer >
		{
			return SizableCollection.Size;
		}

		method Empty< Collection >() : xxx
		{
			///
		}
		
		features Basics
		{
			////REVIEW: No!!  Rooted too far up!
			
			abstract method Add< Object >( mutable Collection< Object >, Object ) : Boolean;
			
			abstract method Remove< Object >( mutable Collection< Object >, Object ) : Boolean;
			
			method RemoveAll< Element >( mutable Collection< Element >, Predicate : Element -> Boolean )
			{
			}            
		}

		features Sorting
		{
			[ Description( "Sort the given v:Collection in place." ) ]
			////TODO: need constraint for elements to be ordered and for the collection to allow swapping elements
			abstract method Sort< Element >( mutable Collection< Element > );

			[ Description( "Return a new copy of the collection where the elements are sorted." ) ]
			////TODO: same here; need more constraints
			abstract method Sorted< Element >( Collection< Element > ) : Collection< Element >;
		}
								
		features Functors
		{
			[ Description( "" ) ]
			method Filter< Object >( mutable Collection< Object >, Predicate : Object -> Boolean ) // Remove() ??  RemoveAll() ??
			{
				////TODO
			}
			
			method Filter< Object >( mutable AssociativeCollection< Object >, Predicate : Object -> Boolean )
			{
			}
		
			////REVIEW: instead have method to turn iterator into new collection
			method Select< Object >( Collection< Object >, Predicate : Object -> Boolean ) : Collection< Object >
			{
				////TODO
			}
						

			[ Description( "Apply the given v:Function to all elements in the v:Collection." )
			  Parameter( "Collection", "Collection to iterate over." )
			  Parameter( "Function", "Function that is called for each element in the collection." ) ]
			method Each< Element >( Collection< Element >, Function : Element -> Nothing )
			{
				loop Function( Collection.Elements! );
			}
			
			[ Description( "Apply the given v:Function to all elements in the v:Collection and collect the results." ) ]
			method Each< Element, Result : Object >( Collection< Element >, Function : Element -> Optional< Result > ) : mutable List< Result >
			{
				local List := New< List< Result > >;
				loop
				{
					local Result := Function( Collection.Elements! );
					
					if ( Result != Nothing )
						List.Append( result );
				}
				
				return List;
			}
			
			method Each!< Element, Result : Object >( Collection< Element, Function : Element -> Result ) : Result
			{
				loop
				{
					local Element := Collection.Elements!;
					yield! Function( Element );
				}
			}
		}
	}
}
