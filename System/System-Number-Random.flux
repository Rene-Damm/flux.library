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

////TODO: move to System.Math
module System::Number::Random
{
	features Types
	{
		[ Description( "A stream that yields an infinite sequence of random numbers." ) ]
		type RandomNumberStream< Number > = RandomInputStream< Number >;
		
			[ Description( "A stream that, based on a given seed, yields a predictable sequence of "
						   "pseudo-random numbers based on the seed." ) ]
			type PseudoRandomNumberStream< Number > : RandomNumberStream< Number >;
	}
	
	features Fields
	{
		field RandomIntegers( Global ) : mutable RandomNumberStream< Integer >;

		[ Description( "Seed value for the pseudo-random number stream." )
		  Detail( "The seed value determines the sequence of pseudo-random numbers produced by the "
				  "stream.  The same seed will produce the same sequence of numbers." ) ]
		mutable field Seed< Number >( PseudoRandomNumberStream ) : Number;
	}
	
	features Methods
	{
	}
}
