[ Description( "" )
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

////REVIEW: this should be associated with general debugging stuff

module System::Assert
{
	features Methods
	{
	  	[ Debug ] // Needs corresponding method in Release; may not work with assert interface if this should be used by unit tests, too
		method Assert::That< Value : Object >( Value, Constraint : Value -> Boolean )
		{
			if ( !Constraint( Value) )
				Assert::Fail( ... Constraint.To< String > );
		}

		method Assert::IsTrue( Boolean )
		{

		}

		method Assert::AreEqual( A : Object, B : Object )
		{

		}

		method Assert::AreEqual< Object >( A : Enumerable< Object >, B : Enumerable< Object > )
		{

		}
		
		method Is::True() : Object -> Boolean
		{
			return ( Value => Value == True );
		}

		method Is::False() : Object -> Boolean
		{
			return ( Value => Value == False );
		}

		method Is::EqualTo< Value : Object >( Expected : Value ) : Object -> Boolean
		{
			return ( Value => Value == Expected );
		}
	}
}
