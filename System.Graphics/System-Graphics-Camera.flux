
module Graphics::Camera
{
    features Types
    {
        abstract type Camera;

            type PerspectiveCamera : Camera;

            type OrthographicCamera : Camera;
    }

    features Fields
    {
        mutable field Transform( Camera ) : mutable Transform;

        mutable field NearClip( Camera ) : NonNegative< Float >;

        mutable field FarClip( Camera ) : NonNegative< Float >;

        mutable field FieldOfView( PerspectiveCamera ) : NonNegative< Float >;
    }
}
