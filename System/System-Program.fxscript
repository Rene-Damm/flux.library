[ Description( "" ) ]
[ Copyright( "Copyright (C) 2012-2014 Rene Damm" ]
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

////REVIEW: nope, not like that; though... even with the REST stuff, programs still have these phases (except update) 

module System::Program
{
    features Types
    {
        ////REVIEW: why have this?
        object Program : NamedObject;

        abstract type Program::Operation : Operation;
        
            type Program::Startup : Program::Operation;
            type Program::Shutdown : Program::Operation;
            type Program::Resume : Program::Operation;
            type Program::Suspend : Program::Suspend;
    }

    features Methods
    {
        function OnStartup( mutable Program )
        {
        }

        around method OnStartup( Program )
        {
            try ( New< Program::Startup > )
            {
                resend;
            }
        }

        function OnShutdown( mutable Program )
        {
        }

        around method OnShutdown( Program )
        {
            try ( New< Program::Shutdown > )
            {
                resend;
            }
        }

        function OnSuspend( mutable Program )
        {
        }

        function OnResume( mutable Program )
        {
        }
    }
}

module System::Program
{
    features Types
    {
        ////REVIEW: why???  would you have multiple programs in a single programs?  that's semantical nonsense.  move to main?
        type Program : NamedObject;

        abstract type Program::Operation : Operation
        {
            type Startup : Program::Operation;
            type Shutdown : Program::Operation;
            type Update : Program::Operation;
            type Suspend : Program::Operation;
            type Resume : Program::Operation;
        }
    }

    features Fields
    {
        [ Description( "" ) ]
        field Program( Program::Operation ) : Program;
    }

    features Methods
    {
        [ Description( "Called by the host when the program is started up.") ]
        method OnStartup( mutable Program )
        {
        }

        [ Description( "Wrap f:OnStartup in t:Program::Operation::Startup operation." ) ]
        around method OnStartup( Program )
        {
            try ( Program::Startup( Program ) )
            {
                resend;
            }
        }
        
        method OnShutdown( mutable Program )
        {
        }

        [ Description( "Wrap f:OnShutdown in t:Program::Operation::Shutdown operation." ) ]
        around method OnShutdown( Program )
        {
            try ( Program::Shutdown( Program ) )
            {
                resend;
            }
        }

        method OnUpdate( mutable Program )
        {
        }

        [ Description( "Wrap f:OnUpdate in t:Program::Operation::Update operation." ) ]
        around method OnUpdate( Program )
        {
            try ( Program::Update ( Program ) )
            {
                resend;
            }        
        }
                
        method OnSuspend( mutable Program )
        {
        }

        [ Description( "Wrap f:OnSuspend in t:Program::Operation::Suspend operation." ) ]
        around method OnSuspend( Program )
        {
            try ( Program::Suspend ( Program ) )
            {
                resend;
            }
        }

        method OnResume( mutable Program )
        {
        }

        [ Description( "Wrap f:OnResume in t:Program::Operation::Resume operation." ) ]
        around method OnResume( Program )
        {
            try ( Program::Resume ( Program ) )
            {
                resend;
            }
        }
    }
}
