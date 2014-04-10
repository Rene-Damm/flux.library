
////REVIEW: should this be 'Editor::Resource'??

module System::Resource
{
    features Types
    {
        [ Description( "A resource is something that can be uniquely identified by a URI." ) ]
        abstract type Resource;

        [ Description( "A resource is anonymous when its URI is empty." ) ]
        type AnonymousResource : Resource
            when ( Resource.Uri == EmptyUri );
    }

    features Fields
    {
        field Uri( Resource ) : Uri;
    }

    features Methods
    {
        method IsAnonymous( Resource ) : Boolean
        {
            return False;
        }

        method IsAnonymous( AnonymousResource ) : True
        {
            return True;
        }
    }
}
