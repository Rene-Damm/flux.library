
module Editor::Project
{
    features Imports
    {
        import type Resource;
        import type EditorProgramHost;
    }

    features Types
    {
        type Project : Resource;
    }

    features Fields
    {
        [ Description( "Enumeration of all projects that are currently loaded into the editor." ) ]
        field Projects( EditorProgramHost ) : Enumerable< Project >;
    }
}
