[ Description( "Functionality for working with strings and characters." )
[ Copyright( "Copyright (C) 2012-2015 Rene Damm" ]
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

module System::Text
{
	features Types
	{
		[ Description( "An object that represents a piece of textual data." ) ]
		abstract type Text;
		
			[ Description( "An object that represents a single character." ) ]
			final sealed immutable type Character : Text;
			
			[ Description( "An object that represents a sequence of characters." ) ]
			abstract type String :   Text
								   & AssociativeCollection< Integer, Character >
								   & SequentialCollection< Character >
								   & InvariableSizeCollection< Character >;
				
				[ Description( "An empty collection of characters is also a t:String." ) ]
				extend type EmptyCollection< Character > : String;

				[ Description( "" ) ]
				[ Note( "Be aware that v:EmptyString is not the only representation of an empty string. "
						"A t:MutableString with no contents equally represents an empty string, for example." ) ]
				object EmptyString = EmptyCollection< Character >;
			
				[ Description( "A string that, once created, does not allow its contents to be modified." ) ]
				[ Note( "All string literals are of this type." ) ]
				final sealed immutable type ImmutableString : String;
				
				[ Description( "A string that allows its contents to be modified." ) ]
				type MutableString : String;
				
				[ Description( "A t:String that refers to a subsection of another t:String." ) ]
				immutable type Substring : String & Subcollection< Character >;

			abstract type StringComparison : Enumeration;

				object StringComparison::Ordinal : StringComparison;

				object StringComparison::Lexicographic : StringComparison;
	}
	
	features Fields
	{
		[ Description( "Length of the string in characters." ) ]
		external field Size( ImmutableString ) : NonNegative< Integer >;

		read method Size( MutableString ) : NonNegative< Integer >;
		
		private write method Size( mutable MutableString, NewSize : NonNegative< Integer > );
		
		private mutable field Buffer( MutableString ) : Array< Character >;
		
		field String( Substring ) : String;
		field StartIndex( Substring ) : Integer;
		
		[ Description( "Number of characters to include from the source v:String starting at v:StartIndex." ) ]
		field Size( Substring ) : Integer
			invariant Substring.String.Size >= ( Substring.StartIndex + Substring.Size );
	}

	features Methods
	{
		[ Description( "The default string is v:EmptyString." ) ]
		[ Returns( "v:EmptyString." ) ]
		method Default< String >() : EmptyString
		{
			return EmptyString;
		}
		
		[ Description( "The default character is the NUL (U+0000) character." ) ]
		[ Returns( "The NUL (U+000) character." ) ]
		method Default< Character >()
		{
			return '\0';
		}
		
		[ Description( "Create a new immutable string consisting of the concatenation of the given strings." ) ]
		method New< ImmutableString >( Text... ) : ImmutableString
		{
			throw object : NotImplementedException;
		}

		[ Description( "Create a new mutable string consisting of the concatenation of the given strings." ) ]
		method New< MutableString >( Text... ) : mutable MutableString
		{
			throw object : NotImplementedException;
		}
		
		method New< MutableString >( ReserveSize : Integer ) : mutable MutableString
		{
			throw object : NotImplementedException;
		}
				
		[ Description( "Default conversion to string." ) ]
		method To< String >( Object ) : ImmutableString
		{
			return Object.Type.To< String >;
		}
		
		[ Description( "" ) ]
		sealed method To< MutableString >( Object ) : mutable MutableString
		{
			local Buffer := New< MutableString >;
			Buffer.Append( Object.To< String > );
			return Buffer;
		}

		[ Description( "Returns a string of length one with the given character." ) ]
		method To< String >( Character ) : ImmutableString
		{
			throw object : NotImplementedException;
		}
		
		[ Description( "Turn a sequential list of characters into a string." ) ]
		method To< String >( Enumerable< Character > ) : ImmutableString
		{
			throw object : NotImplementedException;
		}
		
		features Operators
		{
			external method \[]( ImmutableString, Index : Integer ) : Character;
			
			method \[]( SubString, Index : Integer ) : Character
			{
				return SubString.String[ SubString.StartIndex + Index ];
			}
			
			[ Description( "Concatenate two strings." ) ]
			method \+( A : String, B : String ) : MutableString
			{
				////TODO
			}
			
			[ Description( "Handle the case of appending or prepending to an empty string." ) ]
			before method \+( A : String, B : String ) : String
			{
				local AIsEmpty := A.IsEmpty;
				local BIsEmpty := B.IsEmpty;
				
				if ( AIsEmpty && BIsEmpty )
					return EmptyString;
				else if ( AIsEmpty )
					return B;
				else if ( BIsEmpty )
					return A;
			}
			
			method \+( String, Object ) : MutableString
			{
				return String + Object.To< String >;
			}
		}
		
		features Appending and Prepending
		{
			method Append( mutable MutableString, Object )
			{
				MutableString.Append( Object.To< String > );
			}
			
			method Append( mutable MutableString, String )
			{
				throw object : NotImplementedException;
			}
			
			method Append( mutable MutableString, String... )
			{
				throw object : NotImplementedException;
			}
			
			method Append( mutable MutableString, Character )
			{
				throw object : NotImplementedException;
			}
			
			method Concatenate( String... ) : ???
			{
				throw object : NotImplementedException;
			}
		}
		
		features Searching and Replacing
		{
			////REVIEW: move to collections
			
			[ Description( "Returns v:True if v:String starts with the given v:Character." )
			  Example( "\"abc\".StartsWith( 'a' ) // True" )
			  Example( "\"abc\".StartsWith( 'A' ) // False" ) ]
			method StartsWith( String, Character ) : Boolean
			{
				return ( String[ 0 ] == Character );
			}

			[ Description( "Returns True if 'String' starts with the given 'Substring'." )
			  Example( "\"abc\".StartsWith( \"ab\" ) // True" )
			  Example( "\"abc\".StartsWith( \"AB\" ) // False" ) ]
			method StartsWith( String, Substring : String ) : Boolean
			{
				if ( Substring.Size > String.Size )
					return False;

				local Index ::= 0;
				loop
				{
					While!( String[ Index ] == Substring[ Index ] );
					++ Index;
				}
				
				return ( Index == Substring.Size );
			}

			[ Description( "Replace v:Substring in v:MutableString with v:Replacement." ) ]
			[ Example( <<EOM
				str[ "foo" ] = "bar";
			  EOM ]
			method \[]( MutableString, Substring : String, Replacement : String ) : MutableString
			{
				NotImplemented();
			}
		}
		
		features Formatting
		{
			method ExpandWith( String, Object... ) : String
			{
			
			}
		}
	}
}
