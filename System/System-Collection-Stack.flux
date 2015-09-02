
module System::Collection::Stack
{
    features Types
    {
        private type Element = Object;

        abstract type StackCollection< Element > : Collection< Element >;

        type SizableStackCollection< Element > = StackCollection< Element > & SizableCollection< Element >;
    }

    features Methods
    {
        abstract method Push< Element >( mutable StackCollection< Element >, Element );

        [ Description( "" ) ]
        abstract method Push< Element >( mutable SizableStackCollection< Element >, Element )
            ensures StackCollection.Size == initial( StackCollection.Size ) + 1;

        abstract method Pop< Element >( mutable StackCollection< Element > ) : Element
            requires !StackCollection.IsEmpty;

        [ Description( "Popping an element off the stack must adjust f:Size." ) ]
        abstract method Pop< Element >( mutable SizableStackCollection< Element > ) : Element
            ensures SizableStackCollection.Size == initial( SizableStackCollection.Size ) - 1;

        abstract method Top< Element >( mutable StackCollection< Element > ) : Element
            requires !StackCollection.IsEmpty;

        abstract method Top< Element >( mutable SizableStackCollection< Element > ) : Element
            requires Size Does Not Change : initial( SizableStackCollection.Size ) == SizableStackCollection.Size;
    }
}
