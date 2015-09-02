
module System::Input
{
    features Types
    {
        abstract type InputDevice;

        type InputEvent;

            type TextInputEvent : InputEvent;

        abstract type InputSource : Enumeration;

        object InputManager;
    }

    features Fields
    {
        field Source( InputEvent ) : InputSource;

        field Text( TextInputEvent ) : String;

        [ Description( "Index of the device in its own device type group." )
          Details( "Gamepads, for example, form their own group.  The first gamepad in this "
                   "group gets an index of 0." ) ]
        field IndexInDeviceGroup( InputDevice ) : NonNegative< Integer >;

        field Devices( InputManager ) : mutable ArrayedCollection< InputDevice >;
    }

    features Methods
    {
        method OnInputDeviceConnected( mutable InputDevice )
        {
        }

        method OnInputDeviceDisconnected( mutable InputDevice )
        {
        }

        method OnInputEvent( mutable InputDevice, InputEvent )
        {
        }
    }
}
