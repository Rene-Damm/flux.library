[ Description( "." )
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

////TODO: turn Array into an abstract type (alias of ArrayedCollection); use subclasses to give concrete implementations

module System::Collection::Array
{
	features Types
	{
		private type Element = Object;

		////REVIEW: should this rather be a 64bit value?
		type ArrayIndex = NonNegative< Integer >;

		final sealed type Array< Element > : ArrayedCollection< ArrayIndex, Element > &
											 InvariableSizeCollection< Element >;

		object Array< Element >::Empty : Array< Element >;
	}

	features Fields
	{
		[ Description( "Number of elements in the array." ) ]
		external field Size( Array ) : NonNegative< Integer >;
	}
	
	features Methods
	{
		external method New< Array< Element >, Element >( Size : Integer ) : mutable Array< Element >;

		method IsValidKey( Array, ArrayIndex ) : Boolean
		{
			return ( Integer <= Array.Size );
		}

		external final method \[]< Object >( Array< Object >, Index : Integer ) : Object;
		external final method \[]< Object >( mutable Array< Object >, Index : Integer, Object );
		external final method Contains< Object >( Array< Object >, Object ) : Boolean;

		[ Description( "Return an enumeration of the array's contents in backwards order." ) ]
		method Backwards< Element >( Array< Element > ) : Enumerable< Element >
		{
			local iterator Elements!( Array< Element > ) : Element
			{
				local Index := Array.Size - 1;
				loop
				{
					While!( Index >= 0 );
					yield Array[ Index ];
					-- Index;
				}
			}

			return bind ( Elements! );
		}
	}
}

[ Description( "Unit tests for m:System::Collection::Array." ) ]
module Test::System::Collection::Array
{
	features Methods
	{
		[ Test ]
		method Test::New()
		{
		}

		[ Test ]
		method Test::IsValidKey()
		{
			local Empty := object : Integer[] {};
			local NonEmpty := object : Integer[] { 1, 2, 3 };

			Assert::IsFalse( Empty.IsValidKey( 0 ) );
			Assert::IsTrue( NonEmpty.IsValidKey( 0 ) );
			Assert::IsTrue( NonEmpty.IsValidKey( 1 ) );
			Assert::IsTrue( NonEmpty.IsValidKey( 2 ) );
			Assert::IsFalse( NonEmpty.IsValidKey( 3 ) );

			Assert::That( Empty.IsValidKey( 0 ), Is::False );
		}

		[ Test ]
		method Test::Backwards()
		{
			local Forwards := object[] { 1, 2, 3, 4, 5, 6, 7, 8, 9, 0 };
			local Backwards := object[] { 0, 9, 8, 7, 6, 5, 3, 2, 1 };

			Assert::AreEqual( Forwards.Backwards, Backwards );
		}
	}
}
