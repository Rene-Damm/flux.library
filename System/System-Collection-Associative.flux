[ Description( "Abstract framework for working with associative collections (maps)." ) ]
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

module System::Collection::Associative
{
	features Types
	{
		private type Key = Object;
		private type Element = Object;

		[ Description( "A collection where individual elements can be retrieved by a key." ) ]
		abstract type AssociativeCollection< Key, Element > : Collection< Element >;
		
			[ Description( "" ) ]
			abstract type UniqueAssociativeCollection< Key, Element > : AssociativeCollection< Key, Element >;

			abstract type SequentiallyIndexedCollection< Key : Sequential< Key >, Element > : AssociativeCollection< Key, Element > & BackwardsEnumerable< Element >;

				[ Description( "An indexed collection with integer keys that start at zero and grow by one." ) ]
				abstract type ArrayedCollection< Element > : SequentiallyIndexedCollection< Integer, Element >;

		[ Description( "A map is an associative collection." ) ]
		type Map< Key, Element > = AssociativeCollection< Key, Element >;

		[ Description( "A list is a sequential collection indexed by integers." ) ]
		type List< Element > = SequentiallyIndexedCollection< NonNegative< Integer >, Element >;
	}

	features Fields
	{
		[ Description( "Enumeration of all key to Element bindings in the associative collection." ) ]
		field KeyValuePairs< Key, Element >( AssociativeCollection< Key, Element > ) : Enumerable< Pair< Key, Element > >;    
	}

	features Methods
	{
		[ Description( "Returns v:True if the given v:Key is valid for the collection." ) ]
		abstract method IsValidKey< Key >( AssociativeCollection< Key, >, Key ) : Boolean;                        

		method IsValidKey< Element >( ArrayedCollection< Element >, Integer ) : Boolean
		{
			return Integer.IsInRange( 0, AssociativeCollection.Length - 1 );
		}

		method Find< Key, Element >( AssociativeCollection< Key, Element >, Key ) : Element
			requires AssociativeCollection.IsValidKey( Key )
		{
			return AssociativeCollection.TryFind( Key ).Value;
		}

		abstract method TryFind< Key, Element >( AssociativeCollection< Key, Element >, Key ) : Optional< Element >;

		[ ]
		abstract method \[]< Key, Element >( AssociativeCollection< Key, Element >, Key ) : Element
			requires AssociativeCollection.IsValidKey( Key );
			
		[ ]
		abstract method \[]< Key, Element >( mutable AssociativeCollection< Key, Element >, Key, Element )
			requires AssociativeCollection.IsValidKey( Key );
	}
}
