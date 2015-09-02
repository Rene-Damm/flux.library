

module Flyfire::CoarseGrained
{
    features Types
    {
        [ Note( "Every type of fragment must have a mapping both to and from a string." ) ]
        abstract type Fragment;

        [ Note( "Every type of change must have a mapping both to and from a string." ) ]
        abstract type Change;
            abstract type Change::Added : Change;
            abstract type Change::Removed : Change;
            abstract type Change::Modified : Change;

        features Files
        {
            type FileFragment : Fragment;

            abstract type FileContent;
                type FileContent::Text : FileContent;
                type FileContent::Binary : FileContent;

            abstract type FileChange : Change;
                type FileChange::BlockAdded : Change::Added;
                type FileChange::BlockRemoved : Change::Removed;
                type FileChange::BlockModified : Change::Modified;
        }

        features Syntax Trees
        {
            type SyntaxTreeFragment : Fragment;

            abstract type AstCompilationUnit : AstNode;
            abstract type AstDefinition : AstNode;
                type AstFunctionDefinition : AstDefinition;
                type AstTypeDefinition : AstDefinition;
                type AstModuleDefinition : AstModuleDefinition;
            abstract type AstExpression : AstNode;
            abstract type AstStatement : AstNode;
        }

        features Symbol Tables
        {
            type SymbolTableFragment : Fragment;

            abstract type Symbol;
                type TypeSymbol : Symbol;
                type FunctionSymbol : Symbol;
                type ModuleSymbol : Symbol;

            type Scope : Tree< Scope >;
        }

        features Intermediate Code
        {
        }

        features Generated Code
        {
        }

        features Tests
        {
        }

        features Documentation
        {
        }

        features Deployments
        {
        }
    }

    features Fields
    {
        features Files
        {
            mutable field Contents( File ) : mutable FileContent;

            mutable field ContentType( FileContents ) : String;
        }

        features Syntax Trees
        {
            mutable field Ast( SyntaxTreeFragment ) : mutable AstCompilationUnit;
        }

        features Symbol Tables
        {
            mutable field ToplevelScope( SymbolTableFragment ) : mutable Scope;
        }
    }

    features Methods
    {
    }
}

module Flyfire::FineGrained
{
    features Types
    {
        abstract type Fragment;
        
        features Syntax Tree Fragments
        {
            abstract type SyntaxTreeFragment : Fragment;
                type CompilationUnitFragment : SyntaxTreeFragment;
                abstract type DefinitionFragment : DefinitionFragment;
                    type ModuleDefinitionFragment : DefinitionFragment;
                    type TypeDefinitionFragment : DefinitionFragment;
                    type FunctionDefinitionFragment : DefinitionFragment;
        }

        features Symbol Tree Fragments
        {
            abstract type SymbolFragment : Fragment; 
                type FunctionSymbolFragment : SymbolFragment;
                type TypeSymbolFragment : SymbolFragment;
                type VariableSymbolFragment : SymbolFragment;

            type ScopeFragment : Fragment;
        }

        features Instruction Fragments
        {
            abstract type InstructionBlockFragment : Fragment;
        }

        features Generated Code Fragments
        {
        }
    }

    features Fields
    {
        features Sytax Tree Fragments
        {
            field Definitions( CompilationUnitFragment ) : mutable List< mutable DefinitionFragment >;
        }
    }

    features Methods
    {
        [ Description( "Enumerate the fragments that feed into v:Fragment." ) ]
        abstract iterator method Inputs!( Fragment ) : Fragment;

        [ Description( "Enumerate the fragments that v:Fragment feeds into." ) ]
        abstract iterator method Outputs!( Fragment ) : Fragment;

        features Syntax Tree Fragments
        {
            iterator method Outputs!( CompilationUnitFragment ) : Fragment
            {
                loop yield CompilationUnitFragment.Definitions.Elements!;
            }
        }
    }
}