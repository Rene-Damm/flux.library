[ Description( "Functionality for working with strings and characters." )
  Copyright( "Copyright (C) 2015 Rene Damm"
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

module System::Text::Casing
{
	features Types
	{
		abstract type TextCase : Enumeration;
		
			object TextCase::Upper : Casing;
			
			object TextCase::Lower : Casing;
			
			object TextCase::Title : Casing;
			
			object TextCase::Mixed : Casing;
	}
	
	features Fields
	{
		field Casing( Text ) : TextCase;

		[ Description( "Single-character text is restricted to just upper or lower case." ) ]
		field Casing( Character ) : TextCase::Upper | TextCase::Lower;
	}
	
	features Methods
	{
		[ Description( "Return true if the given text is completely in upper case." ) ]
		method IsUpperCase( Text ) : Boolean
		{
			return ( Text.Casing == TextCase::Upper );
		}

		[ Description( "Return true if the given text is completely in lower case." ) ]
		method IsLowerCase( Text ) : Boolean
		{
			return ( Text.Case == LowerCase );
		}

		abstract method ToUpperCase< Text >( Text ) : Text;

		abstract method ToLowerCase< Text >( Text ) : Text;

		[ Description( "Convert the given character to upper case." ) ]
		external method ToUpperCase( Character ) : Character;

		[ Description( "Convert the given character to lower case." ) ]
		external method ToLowerCase( Character ) : Character;
	}
}
