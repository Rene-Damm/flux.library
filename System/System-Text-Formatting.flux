
module System::Text::Formatting
{
    features Methods
    {
        [ Description( "'Expands' the given format string using the extra arguments." )
          Example( "\"{0} {1}{2}\".ExpandWith( \"Hello\", \"World\", '!' ); // Gives \"Hello World!\"" ) ]
        method ExpandWith( Format : String, ... ) : mutable MutableString
        {
            loop
            {
            
            }
            throw object : NotImplementedException;
        }
    }
}
