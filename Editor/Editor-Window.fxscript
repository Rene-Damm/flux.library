
module Editor::Window
{
    features Types
    {
        type Window;

        abstract type Window::Operation : Operation
        {
            type Close : Window::Operation;
            type GainFocus : Window::Operation;
            type LoseFocus : Window::Operation;
        }
    }

    features Fields
    {
        mutable field HasFocus( Window ) : Boolean;
    }

    features Methods
    {
        method OnGainFocus( mutable Window )
        {
            Window.HasFocus = True;
        }

        method OnLoseFocus( mutable Window )
        {
            Window.HasFocus = False;
        }

        method OnClose( mutable Window )
        {
        }

        method Close( mutable Window )
        {
        }
    }
}
