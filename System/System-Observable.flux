[ Description( "" )
  Copyright( "Copyright (C) 2014-2015 Rene Damm"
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


module System::Observable
{
    features Types
    {
        private type Value = Object;

        [ Description( "An object that pushes v:Value:s to listeners." ) ]
        [ Details( "Observables are the counterpart to enumerations. Enumerations produce objects on request "
                   "whereas observables produce objects when available." ) ]
    	abstract type Observable< Value >;

        abstract type Observer< Value >;
    }

    features Fields
    {
        field OnCompleted< Value >( Observer< Value > ) : ;
        field OnError( Observer ) : ;
        field OnNext( Observer ) : ;
    }
}