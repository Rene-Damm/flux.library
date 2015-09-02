[ Description( "" ) ]
[ Copyright( "Copyright (C) 2014 Rene Damm" ]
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

method System::Stream
{
	features Types
	{
		private type Element = Object;

		[ Description( "" ) ]
		[ Details( "Conceptually, a stream is like an iterator method call turned into an actual, stateful object. "
				   "Unlike an iterator call, which has its state implicit in the control flow of the program, "
				   "a stream can be freely passed around and accessed at leisure." ) ]
		abstract type Stream< Element >;
		
			abstract type BufferedStream< Element > : Stream< Element >;
			
			[ Description( "An object that converts a stream of one type into a stream of another type." ) ]
			[ TypeParameter( "From", "Element type being converted from." ) ]
			[ TypeParameter( "To", "Element type being converted to." ) ]
			abstract type StreamConverter< From : Element, To : Element > : Stream< To >;
		
			[ Description( "A stream which elements can be read from." ) ]
			abstract type InputStream< Element > : Stream< Element > & Enumerable< Element >;
			
				[ Description( "An input stream that allows to look ahead to see upcoming elements." ) ]
				abstract type LookAheadInputStream< Element > : InputStream< Element >;

					[ Description( "An input stream which allows to look arbitrarily far ahead in the stream." ) ]
					abstract type ArbitraryLookAheadInputStream< Element > : LookAheadInputStream< Element >;
				
				[ Description( "An input stream that buffers the " ) ]
				type BufferedInputStream< Object > = InputStream< Object > & BufferedStream< Object >;
				
				type InputStreamConverter< From : Object, To : Object > = InputStream< To > & StreamConverter< From, To >;
				
				[ Description( "A stream that returns random instances of the given t:Object type." ) ]
				abstract type RandomInputStream< Element > : InputStream< Element >;
							
			[ Description( "A stream which elements can be written to." ) ]
			abstract type OutputStream< Element > : Stream< Element >;
			
				type BufferedOutputStream< Object > = OutputStream< Object > & BufferedStream< Object >;
				
				type OutputStreamConverter< From : Object, To : Object > = OutputStream< To > & StreamConverter< From, To >;
			
			[ Description( "A stream that can be positioned to a specific element within the stream." ) ]
			abstract type PositionableStream< Position : Object = Integer > : Stream;
			
			[ Description( "An input stream of a finite, predictable size." ) ]
			abstract type SizableInputStream : InputStream;
			
		[ Description( "Exception that is thrown when attempting an illegal operation on a stream." ) ]
		abstract type StreamException : Exception;
		
			[ Description( "Exception that is thrown if one tries to read past the end of a stream." ) ]
			type EndOfStreamException : StreamException;
	}
	
	features Fields
	{
		mutable field Position< Position : Object = Integer >( PositionableStream< Position > ) : Position;
		
		field Size( SizableInputStream ) : Integer;
		
		[ Description( "Stream that is being converted from." ) ]
		field UnderlyingStream< To : Object, From : Object >( StreamConverter< To, From > ) : Stream< From >;
	}
	
	features Methods
	{
		[ Description( "If v:True, the input stream has exhausted all its elements.  If v:False, more elements "
					   "can be read from the stream." ) ]
		[ Example( "Read element from stream if stream is not at end.", ( InputStream ) => {
			if ( InputStream.IsAtEnd )
				return Nothing;
			return Stream.Read; } ]
		abstract method IsAtEnd( InputStream ) : Boolean;
		
		[ Description( "Read the next element from the input stream." ) ]
		[ Exception( "t:EndOfStreamException", "" ) ]
		abstract method Read< Element >( mutable InputStream< Element > ) : Element;
		
		[ Description( "Write an element to the output stream." ) ]
		abstract method Write< Element >( mutable OutputStream< Element >, Element );
		
		method TryRead< Element >( mutable InputStream< Element > ) : Optional< Element >
		{
			if ( InputStream.IsAtEnd )
				return Nothing;
				
			return InputStream.Read;
		}
		
		method Read< Element >( mutable InputStream< Element >, Count : NonNegative< Integer >, Buffer : mutable Element[] ) : 
		{
		}
		
		method TryRead< Element >( mutable InputStream< Element >, Count : Integer ) : ( )
		{
		}
		
		method Write< Element >( mutable OutputStream< Element >, Buffer : Enumerable< Element > )
		{
		}

		abstract method PeekNext< Element >( LookAheadInputStream< Element > ) : Element;

		method TryPeekNext< Element >( LookAheadInputStream< Element > ) : Optional< Element >
		{
		
		}

		abstract method PeekNth< Element >( LookAheadInputStream< Element >, Index : NonNegative< Integer > ) : Element;

		iterator Elements!< Object >( mutable InputStream< Object > ) : Object
		{
			loop
			{
				While!( !InputStream.IsAtEnd ) );
				
				yield InputStream.Read;
			}
		}
	}
}