
module System::Graphics::Light
{
    features Types
    {
        abstract type Light;

            type PointLight : Light;

            type SpotLight : Light;

            type DirectionalLight : Light;
    }

    features Fields
    {
        mutable field Color( Light ) : Color;

        mutable field Range( PointLight ) : NonNegative< Float >;
    }
}
