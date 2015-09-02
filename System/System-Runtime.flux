
method System::Runtime
{
    features Fields
    {
        ////REVIEW: problem is there may be lots of implementations for a single function
        field Code( Function ) : SequentialCollection< Byte >;
    }

    features Methods
    {
        external method StackTrace();

        external method DebugBreak();
    }
}