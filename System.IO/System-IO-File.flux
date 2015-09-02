
module System::IO::File
{
    features Types
    {
        abstract type FileType : Traits::Named;
    }

    features Fields
    {
        field Description( FileType ) : String;
    }
}
