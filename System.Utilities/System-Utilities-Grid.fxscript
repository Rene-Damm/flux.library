
module System::Utilities::Grid
{
    features Types
    {
        private type GridCell = Object;

        [ Description( "A grid is a two-dimensional array of grid cells." ) ]
        type Grid< GridCell > : ArrayedCollection< GridCell >;

        [ Description( "Coordinates on the grid are simple 2D vectors." ) ]
        type GridCoordinates = ( X : NonNegative< Float >, Y : NonNegative< Float > );
    }

    features Fields
    {
        [ Description( "" ) ]
        field Width( Grid ) : Positive< Integer >;

        field Height( Grid ) : Positive< Integer >;

        field WrapAround( Grid ) : Boolean;
    }

    features Methods
    {
        method New< Grid >( Width : Positive< Integer >, Height : Positive< Integer > ) : mutable Grid
        {

        }

        method Translate< GridCell >( Grid< GridCell >, GridCell, Offset : GridCoordinates ) : GridCell
        {
        }

        method \[]< GridCell >( Grid< GridCell >, X : NonNegative< Integer >, Y : NonNegative< Integer > ) : GridCell
            requires Within Bounds : X < Grid.Width && Y < Grid.Height
        {

        }

        method \[]< GridCell >( Grid, Coordinates : GridCoordinates ) : GridCell
        {
            return Grid[ Coordinates.X, Coordinates.Y ];
        }
    }
}
