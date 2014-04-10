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

module System::Utilities::Uri
{
    features Types
    {
        [ Description( "A Uniform Resource Identifier." ) ]
        abstract type Uri : String;

            [ Description( "" ) ]
            type SimpleUri : Uri;

            [ Description( "A URI that has been fully parsed into its component parts." ) ]
            type ParsedUri : Uri;

            object EmptyUri : Uri;
    }
    
    features Fields
    {
        [ Description( "Whether any of the components of the URI have been changed since the "
                       "last call to f:Compose (or since the URI was constructed)." ) ]
        mutable field IsDirty( Uri ) : Boolean;
        
        mutable field PlainText( Uri ) : String;
        mutable field Scheme( Uri ) : String;
        mutable field UserName( Uri ) : String;
        mutable field Password( Uri ) : String;
        mutable field Host( Uri ) : String;
        mutable field Port( Uri ) : String;
        mutable field Query( Uri ) : mutable Dictionary< String, String >;
        mutable field Fragment( Uri ) : String;
    }
    
    features Methods
    {
        features Conversions
        {
            method To< String >( Uri ) : String
            {
                return Uri.PlainText;
            }
        }
        
        features Accessors
        {
            [ Description( "Mark URI as dirty if scheme is changed." ) ]
            before write method Scheme( mutable Uri, String )
            {
                if ( Uri.Scheme != String )
                    Uri.IsDirty = True;
            }
            
            [ Description( "Mark URI as dirty if user name is changed." ) ]
            before write method UserName( mutable Uri, String )
            {
                if ( Uri.UserName != String )
                    Uri.IsDirty = True;
            }
            
            before write method Password( mutable Uri, String )
            {
                if ( Uri.Password != String )
                    Uri.IsDirty = True;
            }
        }
        
        method Parse( mutable Uri )
        {
        }
        
        method Compose( mutable Uri )
        {
        }
    }
}
