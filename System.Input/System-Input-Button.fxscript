
module System::Input::Buttons
{
    features Imports
    {
        import type InputSource;
        import type InputDevice;
    }

    features Types
    {
        abstract type Button : InputSource;

            object Button1 : Button;

            object LeftMouseButton = Button1;
            object RightMouseButton = Button2;
            object MiddleMouseButton = Button3;
    }

    features Methods
    {
        method OnButtonPressed( InputDevice, Button )
        {
        }

        method OnButtonReleased( InputDevice, Button )
        {
        }
    }
}
