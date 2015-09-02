[ Description( "" )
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

module System::Operation
{
    features Types
    {
        [ Description( "An operation describes a process that is currently on-going and captures "
                       "the data that feeds into the process." ) ]
        immutable type Operation : NamedObject;////REVIEW: doesn't it make more sense to make operations mutable?
    }

    features Fields
    {
        [ Description( "The operation currently being executed by the given thread." ) ]
        field CurrentOperation( Thread ) : Operation;

        [ Description( "The complete stack of operations currently being executed by the given thread. "
                       "The innermost operation is the first element in the operation." ) ]
        field AllOperations( Thread ) : Enumerable< Operation >;
    }

    features Methods
    {
    	method OnBegin( Operation )
    	{

    	}

    	method OnFinish( Operation )
    	{
    		
    	}
    }
}
