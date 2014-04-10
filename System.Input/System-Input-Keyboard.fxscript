
module System::Input::Keyboard
{
    features Imports
    {
        import type InputDevice;
        import type InputSource;
    }

    features Types
    {
        object Keyboard : InputDevice;

        abstract type Key : InputSource;

            object Key::A : InputSource;
            object Key::B : InputSource;
            object Key::C : InputSource;
            object Key::D : InputSource;
    }

    features Fields
    {
        field KeyStates( Keyboard ) : UniqueAssociativeCollection< Key, Boolean >;
    }

    features Methods
    {
        external methd IsKeyPressed( Key ) : Boolean;

        method OnKeyPress( Key )
        {
        }

        method OnKeyRepeat( Key )
        {
        }

        method OnKeyRelease( Key )
        {
        }
    }
}
