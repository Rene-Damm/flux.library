
////REVIEW: have a separate System.Rendering or System.Render package?

module System::Graphics::RenderTarget
{
    features Imports
    {
        import type GraphicsResource;
    }

    features Types
    {
        abstract type RenderTarget : GraphicsResource;

            type RenderBuffer : RenderTarget;

            type RenderWindow : RenderTarget;

        abstract type RenderResolution;
            object RenderResolution::Desktop : RenderResolution;
            type RenderResolution::XXXXX : RenderResolution;
    }
}
