
module User
{
    features Types
    {
        type User;
    }
}

module Program::A
{
    features Imports
    {
        import module User;
        import module System::Web::Html;
        import module System::IPC;
    }

    features Methods
    {
        [ EntryPoint ]
        external method GetUser( UserName : String ) : User;

        [ EntryPoint( "Get", "Users/{UserName}?HTML" ) ]
        method GetUserHtml( UserName : String ) : HtmlElement
        {
            local User := IPC::Invoke< User >
                (
                      "Get"
                    , "Users/{0}".ExpandWith( UserName )
                    , Result -> { }
            return Parse< Html >
                ( "<html><body><p>{0}</p></body></html>".ExpandWith( User.UserName ) );
            local User := IPC::Get< User >( "Users/{0}".ExpandWith( UserName ) );
        }
    }
}

module Program::B
{
    features Imports
    {
        import module User;
    }

    features Methods
    {
        [ EntryPoint( "Get", "Users/{UserName}" ) ]
        method GetUser( UserName : String ) : User
        {
            // Return dummy object.
            return object : User
            {
                UserName = UserName
            };
        }
    } 
}