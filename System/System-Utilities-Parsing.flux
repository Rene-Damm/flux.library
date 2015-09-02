[ Description( "A framework for constructing stream parsers." ) ]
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

////REVIEW: construct parsers out of two things: a recognizer and a translator.
////    I.e. don't have the parser itself be both and just return a certain value
////    upong successfully recognizing a pattern, but rather let one part do the
////    the recognition and have a second part make the decision what to do with
////    the recognized data.
////    NOTE: this is basically a rediscovery of what every parser generator out
////        there does.

module System::Utilities::Parsing
{
    features Types
    {
        [ Description( "" ) ]
        private type Token = Object;

        private type Value = Object;
        
        private type State = Object;    

        private type TokenIndex = NonNegative< Integer >;

        [ Description( "An input stream needs to provide look-ahead and positioning capabilities to be usable for pasing." ) ]
        type ParseableInputStream< Token > =   LookAheadInputStream< Token >
                                             & PositionableStream< TokenIndex >;

        type ParseResult< Value > = Value | ParseError;

        ////REVIEW: state should move into the role of 'this'; must be allowed to be mutable
        [ Description( "A parser is a function that recognizes structure in all or part of an input stream of tokens and turns the recognized structure "
                       "into a corresponding constructed value." ) ]
        [ Detail( "As a side-effect, a parser will advance the given v:Stream as far as it gets in the input." ) ]
        type Parser< Token, Value, State > = ( mutable Stream : ParseableInputStream< Token >, State ) -> ParseResult< Value >;

        abstract type Parser< Token, Value, State >;

        immutable type ParseError;

        [ Description( "" ) ]
        immutable type ParseRegion : Range< TokenIndex >;
    }

    features Fields
    {
        [ Description( "Rename v:Min to v:LeftPosition." ) ]
        field LeftPosition( ParseRegion ) = ParseRegion.Min;////REVIEW: syntax too easily ambiguous with initialization; problem, though?

        [ Description( "Rename v:Max to v:RightPosition." ) ]
        field RightPosition( ParseRegion ) = ParseRegion.Max;

        [ Description( "The lower bound of a t:ParseRegion is always inclusive (i.e. the token at the given index "
                       "is b:inside the region." ) ]
        field MinInclusive( ParseRegion ) = True;

        [ Description( "The upper bound of a t:ParseRegion is always exclusive (i.e. the token at the given index "
                       "is b:not inside the region." ) ]
        field MaxInclusive( ParseRegion ) = False;
    }

    features Methods
    {
        method New< ParseRegion >( LeftPosition : TokenIndex, RightPosition : TokenIndex ) : ParseRegion
            requires LeftPosition <= RightPosition
        {
            return object : ParseRegion
            {
                  LeftPosition = LeftPosition
                , RightPosition = RightPosition
            };
        }

        [ Description( "Advance v:Stream past the next token if it matches v:Expected." ) ]
        [ Return( "v:True if the next token was v:Expected or v:False if it wasn't (in which case v:Stream is unmodified." ) ]
        method Match< Token >( mutable Stream : ParseableInputStream< Token >, Expected : Token ) : Boolean
        {
            if ( Stream.PeekNext != Expected )
                return False;

            Stream.Read;
            return True;
        }

        method Match< Token >( mutable Stream : ParseableInputStream< Token >, Expected : Enumerable< Token > ) : Boolean
        {
            loop
            {
                local Token := All!( Expected );
                if ( !Stream.Match( Token ) )
                    return false;
            }

            return True;
        }

        method Match< Token >( mutable Stream : ParseableInputStream< Token >, Expected : Token... ) : Boolean
        {
            return Match( Stream, Expected );
        }

        method \|< Token, Value, State >( FirstParser : Parser< Token, Value, State >, SecondParser : Parser< Token, Value, State > ) : Parser< Token, Value, State >
        {
            local function Parse( mutable Scanner< Token >, mutable State ) : Value | ParseError
            {
                local FirstResult := FirstParser( Scanner, State );
                if ( FirstResult.IsA< Value > )
                    return FirstResult;

                ////FIXME: this gives less than optimal parse errors
                return SecondParser( Scanner, State );
            }
            
            return bind ( Parse );
        }

        method \&< Token, Value, State >( FirstParser : Parser< Token, Value, State >, SecondParser : Parser< Token, Value, State > ) : Parser< Token, Value, State >
        {
           ////REVIEW: doesn't work like this; needs combination logic for the result 
        }
    }
}
