[ Description( "Functionality for working with times and time spans." ) ]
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

module System::Time
{
	features Types
	{
		[ Description( "A representation of time." ) ]
		abstract immutable type Time : Traits::Ordered< Time > & Unit;
		
			[ Description( "Time represented as the number of milliseconds since the Epoch." ) ]
			immutable type TimeStamp : Time & NonNegative< Long >;

			[ Description( "Time represented as a string in a specific time format." ) ]
			immutable type TimeString : Time;

			[ Description( "Time " ) ]
			immutable type TimeXXX;
		
		type TimeSpan = Range< Time >;
		
		abstract immutable type Date : Traits::Ordered< Date >;
		
		immutable type DateTime = Time & Date;
	}
	
	features Fields
	{
		field Hours( Time ) : Integer;
		field Minutes( Time ) : Integer;
		field Seconds( Time ) : Integer;
		field Milliseconds( Time ) : Integer;
		
		field Year( Date ) : Integer;
		field Month( Date ) : Integer;
		field Day( Date ) : Integer;
	}
	
	features Methods
	{
		method To< String >( Time ) : String
		{
			////TODO: allow setting a global time format
		}

		method To< String >( Date ) : String
		{
			////TODO: allow estting a global date format
		}

		method Seconds( Integer< Integer > ) : TimeSpan
		{
			////TODO
		}

		////REVIEW: why does it have to be non-negative?
		method Years( NonNegative< Integer > ) : TimeSpan
		{
			return ;
		}
	}
}
