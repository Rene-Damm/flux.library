[ Description( "Types and functions for exception handling." )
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
           
module System::Exception
{
    features Types
    {
        [ Description( "Supertype of objects that describe reasons for the failure of an operation." ) ]
        type Exception;

            type InvalidOperationException : Exception;

            type InvalidStateException : Exception;
        
            [ Description( "An exception that indicates a programming error." ) ]
            abstract type DebugException : Exception;
        
                [ Description( "An exception that indicates that a feature is not yet implemented." ) ]
                type NotImplementedException : DebugException;
                
                [ Description( "An exception that indicates that the contract of a function has been broken." ) ]
                abstract type ContractException : DebugException;
                
                    [ Description( "An exception that indicates that the pre-condition of a function has been violated." ) ]
                    type PreConditionFailedException : ContractException;
                    
                    [ Description( "" ) ]
                    type PostConditionFailedException : ContractException;
                    
                    [ Description( "An exception that indicates that a field invariant has been violated." ) ]
                    type InvariantViolatedException : ContractException;

                    [ Description( "An expression that indicates that an k:assert expression has failed." ) ]
                    type AssertFailedException : ContractException;
    }
    
    features Fields
    {
        field Message( Exception ) : Optional< String >;

        field InnerException( Exception ) : Optional< Exception >;
    }

    features Methods
    {
        [ Description( "Instantiate an exception without a message.") ]
        method New< instantiable Exception >()
        {
            return object : Exception;
        }

        [ Description( "" ) ]
        method New< instantiable Exception >( Message : String )
        {
            return object : Exception
            {
                Message = Message
            };
        }

        method New< instantiable Exception >( Message : String, InnerException : Exception )
        {
            return object : Exception
            {
                Message = Message,
                InnerException = InnerException
            };
        }

        [ Description( "" )
          DoesNotReturn ]
        method NotImplemented( What : String )
        {
            throw New< NotImplementedException >( What );
        }
    }
}
