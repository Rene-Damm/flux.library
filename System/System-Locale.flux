
module System::Locale
{
    features Types
    {
        abstract type Locale;
    }

    features Fields
    {
        field CurrentLocale( Global ) : Local;
    }
}
