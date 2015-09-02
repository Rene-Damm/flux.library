[ Description( "Abstract functionality for objects that have an inherent ordering relation." ) ]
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
           "THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
           "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
           "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
           "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
           "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

module System::Ordered
{
    using Traits;

    features Types
    {
		[ Description( "A type of object that has a clearly established ordering relation with respect to t:Object." ) ]
        [ Detail( "Every two ordered objects of the same type can be compared so that one will either be clearly less than "
                  "the other or both will be equal.  However, given one instance of an ordered type, there is not necessarily "
                  "a clearly defined 'next' instance following it (like it would be the case for integer numbers, for example)." ) ]
		abstract type Traits::Ordered< Object > : Trait;

            [ Description( "A type of object where instances are elements of a clearly defined sequence." ) ]
            [ Detail( "Given one instance of a sequential type, there is a clearly defined 'next' instance of the same type "
                      "which can be gotten to by calling f:++." ) ]
            abstract type Traits::Sequential< Object > : Ordered< Object >;

        [ Description( "A range of values delimited by a lower and an upper bound." ) ]
        immutable type Range< Ordered >;
    }

    features Fields
    {
        [ Description( "The lower bound of the range." ) ]
        field Minimum< Ordered >( Range< Ordered > ) : Ordered;
        
        [ Description( "The upper bound of the range." ) ]
        field Maximum< Ordered >( Range< Ordered > ) : Ordered;

        [ Description( "Whether the lower bound v:Minimum is inclusive or not." ) ]
        field IsMinimumInclusive( Range ) : Boolean;

        [ Description( "Whether the upper bound v:Maximum is inclusive or not." ) ]
        field IsMaximumInclusive( Range ) : Boolean;
    }
    
    features Methods
    {
        using Traits;

        [ Description( "Return v:True if v:A is less than v:B; v:False otherwise." ) ]
        abstract method \< < Object >( A : Ordered< Object >, B : Ordered< Object > ) : Boolean;
        
        [ Description( "Return v:True if v:A is greater than v:B; v:False otherwise." ) ]
        abstract method \> < Object >( A : Ordered< Object >, B : Ordered< Object > ) : Boolean;

        method \<= < Object >( A : Ordered< Object >, B : Ordered< Object > ) : Boolean
        {
            return ( A < B || A == B );
        }

        method \>= < Object >( A : Ordered< Object >, B : Ordered< Object > ) : Boolean
        {
            return ( A > B || A == B );
        }

        abstract method \++ < Sequential< Object > >( Sequential< Object > ) : Sequential< Object >;

        abstract method \-- < Sequential< Object > >( Sequential< Object > ) : Sequential< Object >;

        iterator Up!< Sequential< Object > >( once Sequential< Object > ) : Sequential< Object >
        {
            local Current := Sequential;
            loop
            {
                return! Current;
                ++ Current;
            }
        }

        iterator Down!< Sequential< Object > >( once Start : Sequential< Object > ) : Sequential< Object >
        {
            local Current := Start;
            loop
            {
                return! Current;
                -- Current;
            }
        }

        iterator UpTo!< Sequential< Object > >( once Start : Sequential< Object >, once Limit : Sequential< Object > ) : Sequential< Object >
            requires Start <= Limit
        {
            local Current := Start;
            loop
            {
                if ( Current == Limit )
                    break!;

                return! Current;
                ++ Current;
            }
        }

        iterator DownTo!< Sequential< Object > >( once Start :  Sequential< Object >, once Limit : Sequential< Object > ) : Sequential< Object >
            requires Start >= Limit
        {
            local Current := Start;
            loop
            {
                if ( Current == Limit )
                    break!;

                return! Current;
                -- Current;
            }
        }
    }
}
