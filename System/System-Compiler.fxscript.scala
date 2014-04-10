

module System::Utilities::Parsing::AST
{
    features Imports
    {
        import type ParseRegion;
    }

    features Types
    {
        abstract type ASTNode;
            abstract type ASTError;
            abstract type ASTList< ASTNode >;
    }

    features Fields
    {
        field Region( ASTNode ) : ParseRegion;
    }    
}

module System::Compiler::AST
{
    features Imports
    {
        import type ASTNode;
        import type ParseRegion;

        field Region( ASTNode ) : ParseRegion;
    }

    features Types
    {
        abstract type ASTClause : ASTNode;
            abstract type ASTContractClause : ASTClause;
                type ASTRequiresClause : ASTContractClause;
                type ASTEnsuresClause : ASTContractClause;
                type ASTInvariantClause : ASTContractClause;
            type ASTConstraintClause : ASTClause;

        abstract type ASTModifier : ASTNode;
            type ASTImmutableModifier : ASTModifier;
            type ASTMutableModifier : ASTModifier;
            type ASTSealedModifier : ASTModifier;
            type ASTFinalModifier : ASTModifier;
            type ASTAbstractModifier : ASTModifier;
            type ASTInstantiableModifier : ASTModifier;
            type ASTExternalModifier : ASTModifier;
            type ASTImportModifier : ASTModifier;
            type ASTReadModifier : ASTModifier;
            type ASTWriteModifier : ASTModifier;
            type ASTDefaultModifier : ASTModifier;

        abstract type ASTAttribute : ASTNode;
        abstract type ASTIdentifier : ASTNode;
        abstract type ASTGlobalQualifier : ASTNode;

        abstract type ASTStatement : ASTNode;
            type ASTBreakStatement : ASTStatement;
            type ASTReturnStatement : ASTStatement;
                type ASTYieldStatement : ASTReturnStatement;
            abstract type ASTBlockStatement : ASTStatement;
                type ASTLoopStatement : ASTBlockStatement;
                type ASTIfStatement : ASTBlockStatement;

        abstract type ASTDefinition : ASTNode;
            type ASTFunctionDefinition : ASTDefinition;
            type ASTTypeDefinition : ASTDefinition;
            type ASTModuleDefinition : ASTDefinition;
            type ASTVariableDefinition : ASTDefinition;
            type ASTFieldDefinition : ASTDefinition;
            type ASTMethodDefinition : ASTDefinition;

        abstract type ASTType : ASTNode;
            abstract type ASTCombinationType : ASTType;
                type ASTUnionType : ASTCombinationType;
                type ASTIntersectionType : ASTCombinationType;
                type ASTFunctionType : ASTCombinationType;

        abstract type ASTExpression : ASTNode;
            type ASTLiteralExpression : ASTExpression;
            type ASTNamedExpression : ASTExpression;

        type ASTCompilationUnit : ASTNode;

        private type ClausesList = ASTList< ASTClause | ASTError >;
        private type ModifiersList = ASTList< ASTModifier | ASTError >
        private type AttributesList = ASTList< ASTAttribute | ASTError >;
    }

    features Fields
    {
        field Constraint( ASTConstraintClause ) : ASTExpression;

        field Qualifier( ASTIdentifier ) : ASTIdentifier | ASTError;

        field Clauses( ASTDefinition ) : ClausesList;

        field Modifiers( ASTDefinition ) : ModifiersList;

        field Attributes( ASTDefinition ) : AttributesList;

        field Definitions( ASTCompilationUnit ) : ASTList< ASTDefinition | ASTError >;
    }

    features Methods
    {
        ////REVIEW: these New methods all seem pointless

        method New< ASTModifier >( ParseRegion ) : ASTModifier
        {
            return object : ASTModifier { Region = ParseRegion };
        }

        method New< ASTDefinition >
            (
                  ParseRegion
                , AttributesList
                , ClausesList
                , ModifiersList
            )
        {
            return object : ASTDefinition
                {
                      Region = ParseRegion
                    , Attributes = AttributesList
                    , Clauses = ClausesList
                    , Modifiers = ModifiersList
                };
        }
    }
}

module System::Compiler::Parsing
{
    features Imports
    {
        import type Scanner<>;
        import type ParseResult<,>;

        import type ASTModifier;

        import method IsAtEnd( Scanner ) : Boolean;
        import method NoMatch<,>( Scanner ) : ParseResult<,>;

        import New< ParseRegion >();
    }

    features Types
    {
        type Compiler::ParserState;
    }

    features Fields
    {
    }

    features Methods
    {
        method ParseModifier( mutable Scanner< char >, mutable Compiler::ParserState ) : ParseResult< char, ASTModifier >
        {
            if ( Scanner.IsAtEnd )
                return ParseResult::NoMatch< char, ASTModifier >( Scanner );

            local SavedPosition := Scanner.Position;
            local Result : Optional< ASTModifier > = Nothing;

            local FirstCharacter = Scanner.Next;
            switch ( FirstCharacter )
            {
                case 'i':
                    if (    Scanner.Match( 'm' )
                         && Scanner.Match( 'm' )
                         && Scanner.Match( 'u' )
                         && Scanner.Match( 't' )
                         && Scanner.Match( 'a' )
                         && Scanner.Match( 'b' )
                         && Scanner.Match( 'l' )
                         && Scanner.Match( 'e' )
                         && Scanner.NextIsWordSeparatorOrEOF() )
                        result = object : ASTModifier { Region = ParseResult };
            }
        }

        method ParseDefinition( mutable Scanner< char >, mutable Compiler::ParserState ) : ParseResult< ASTDefinition >
        {

        }
    }
}

module System::Compiler::IR
{
    features Types
    {
        [ Description( "A node is an element in the intermediate representation." ) ]
        abstract type IRNode;

            ////REVIEW: this is ill-conceived; definitions seem to correspond to their named, syntactic element but these
            ////    have no means of introducing more than one implementation at the same time
            [ Description( "A definition is a named container for one or more implementations." ) ]
            abstract type IRDefinition : IRNode;
                type IRModuleDefinition : IRDefinition;
                type IRTypeDefinition : IRDefinition;
                type IRFunctionDefinition : IRDefinition;
                type IRVariableDefinition : IRDefinition;

            [ Description( "An implementation " ) ]
            abstract type IRImplementation : IRNode;
                type IRModuleImplementation : IRImplementation;
                type IRTypeImplementation : IRImplementation;
                type IRFunctionImplementation : IRImplementation;
                type IRVariableImplementation : IRImplementation;

            abstract type IRType : IRNode;
                abstract type IRPredefinedType : IRType;
                    type IRTopType : IRPredefinedType;
                    type IRBottomType : IRPredefinedType;
                abstract type IRCombinationType : IRType;
                    type IRUnionType : IRCombinationType;
                    type IRIntersectionType : IRCombinationType;
                    type IRTupleType : IRCombinationType;
                    type IRFunctionType : IRCombinationType;
                abstract type IRDerivedType : IRType;
                    type IRNamedType : IRDerivedType;
                        type IRDependentType : IRDerivedType;
                        type IRVariableType : IRDerivedType;
                    type IRInstancedType : IRDerivedType;

            abstract type IRInstruction : IRNode;
                type IRInstructionBlock : IRInstruction;
                type IRReturnInstruction : IRInstruction;

            type IRScope : IRNode;

            type IRNamespace< IRDefinition > : IRNode;

            type IRFunction : IRNode;

            type IRProgram : IRNode;

            type IRSource : IRNode;

            type IRRoot : IRNode;
    }

    features Fields
    {
        [ Description( "Every node belongs to a program." ) ]
        field Program( IRNode ) : IRProgram;

        [ Description( "Function and module implementations define their own scopes." ) ]
        field InnerScope( IRFunctionImplementation | IRModuleImplementation ) : IRScope;

        [ Description( "Function, variable, and type implementations have types." ) ]
        mutable field Type( IRFunctionImplementation | IRVariableImplementation | IRTypeImplementation ) : IRType;

        [ Description( "Every instruction " ) ]
        field ResultType( IRInstruction ) : IRType;

        field FeatureGroups( IRModuleImplementation ) : ;

        field Implementations( IRDefinition ) : List< IRImplementation >;

        [ Description( "Namespace that the definition is defined in." ) ]
        field Namespace( IRDefinition ) : IRNamespace;

        field Functions( IRScope ) : IRNamespace< IRFunctionDefinition >;

        field Types( IRScope ) : IRNamespace< IRTypeDefinition >;

        field Modules( IRScope ) : IRNamespace< IRModuleDefinition >;

        field Variables( IRScope ) : IRNamespace< IRVariableDefinition >;

        field GlobalScope( IRProgram ) : IRScope = IRProgram.InnerScope;

        ////global functions and types is a completely new synthesis based on blending all the information from the modules

        [ Description( "" ) ]
        field Functions( IRProgram ) : Map< String, IRFunction >;

        [ Description( "A map of all named types in the program." ) ]
        field Types( IRProgram ) : Map< String, IRType >;
    }

    features Methods
    {
        method Program( IRProgram ) : IRProgram
        {
            return IRProgram;
        }
    }
}

module System::Compiler::Services::Lookup
{

}

module System::Compiler::Services::Mangling
{

}

module System::Compiler::Passes::Collect
{
}


abstract type ComputerLanguage : Enumeration;

    abstract type ProgrammingLanguage : ComputerLanguage;
        object ProgrammingLanguage::JavaScript : ProgrammingLanguage;
        object ProgrammingLanguage::CSharp : ProgrammingLanguage;
        object ProgrammingLanguage::CPlusPlus : ProgrammingLanguage;
        object ProgrammingLanguage::C : ProgrammingLanguage;

    abstract type RuntimeLanguage : RuntimeLanguage;
        object RuntimeLanguage::CIL : RuntimeLanguage;
        object RuntimeLanguage::JavaBytecode : RuntimeLanguage;
        object RuntimeLanguage::LLVMBitcode : RuntimeLanguage;

    abstract type MachineLanguage : ComputerLanguage;

abstract type Runtime : Enumeration;
    object Runtime::CLR : Runtime;
    object Runtime::JavaScript : Runtime;
    object Runtime::JVM : Runtime;
    object Runtime::LLVM : Runtime;


module System::Compiler::Passes::Emit
{
    features Types
    {
        abstract type CodeGenerator;
    }

    features Methods
    {
       abstract method Emit( ComputerLanguage, IRNode node, CodeGenerator generator );
    }
}

module System::Compiler::Passes::Emit::JavaScript
{
    features Types
    {
        type JavaScriptCodeGenerator : CodeGenerator;
    }
    features Methods
    {
        method Emit( ProgrammingLanguage::JavaScript, IRFunctionImplementation, JavaScriptCodeGenerator )
        {
        }
    }
}

module System::Compiler::Diagnostics
{
    features Types
    {
        abstract type Compiler::Diagnostic;
            abstract type Compiler::Warning : Compiler::Diagnostic;
            abstract type Compiler::Error : Compiler::Diagnostic;
    }
}
module System::Compiler
{
    features Imports
    {
        import type ASTCompilationUnit;
    }

    features Types
    {
    }

    features Methods
    {
        method Parse( InputStream ) : ASTCompilationUnit;

        method Translate();

        method Emit();
    }
}