
/////////??????????????

module System::Collection::Stack::List
{
    features Types
    {
        type Stack< Element > : List< Element > & StackCollection< Element >;
    }

    features Methods
    {
        method NewCollection< Stack< Element > >( Element... ) : mutable Stack< Element >
        {
            local Stack := object : Stack< Element >;
            Stack.Reserve( argument.Count );

            loop
            {
                Stack.Push( argument.All! );
            }

            return Stack;
        }
    }
}