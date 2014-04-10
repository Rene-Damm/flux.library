

module System::Input::Mouse
{
    features Imports
    {
        import type InputDevice;
    }

    features Types
    {
        object Mouse : InputDevice;

        [ Description( "" ) ]
        type MousePosition = Float[ 2 ];
    }

    features Fields
    {
        [ Description( "Current position of the mouse cursor in screen coordinates." ) ]
        mutable field CursorPosition( Mouse ) : MousePosition;

        mutable field IsCursorVisible( Mouse ) : Boolean;

        field ButtonStates( Mouse ) : UniqueAssociativeCollection< Button, Boolean >;
    }
}
