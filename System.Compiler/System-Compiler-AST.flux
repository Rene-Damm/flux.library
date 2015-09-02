[ Description( "Types used for representing parsed source code as Abstract Syntax Trees (ASTs)." )
  Copyright( "Copyright (C) 2014 Rene Damm"
  Author( "Rene Damm" ) 
  License( "Permission is hereby granted, free of charge, to any person obtaining a copy of this software "
           "and associated documentation files (the \"Software\"), to deal in the Software without restriction, "
           "including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, "
           "and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, "
           "subject to the following conditions:\n"
           "\n"
           "The above copyright notice and this permission notice shall be included in all copies or substantial "
           "portions of the Software.\n"
           "\n"
           "THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
           "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
           "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
           "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
           "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

module System::Compiler::AST
{
    features Imports
    {
        import type ASTNode;
        import type ASTError;
        import type ASTList<>;
    }

    features Types
    {
        abstract type ASTIdentifier : ASTNode;
        abstract type ASTGlobalQualifier : ASTNode;
        abstract type ASTAttribute : ASTNode;

        abstract type ASTClause : ASTNode;

            [ Description( "Clause that adds a contract expression to a definition." ) ]
            abstract type ASTContractClause : ASTClause;

                [ Description( "A c:requires contract clause on a definition." ) ]
                type ASTRequiresClause : ASTContractClause;

                [ Description( "An c:ensures contract clause on a definition." ) ]
                type ASTEnsuresClause : ASTContractClause;

                [ Description( "An c:invariant contract clause on a definition." ) ]
                type ASTInvariantClause : ASTContractClause;

            type ASTWhenClause : ASTClause;

        abstract type ASTModifier : ASTNode;

            type ASTImmutableModifier : ASTModifier;
            type ASTMutableModifier : ASTModifier;
            type ASTSealedModifier : ASTModifier;
            type ASTFinalModifier : ASTModifier;
            type ASTAbstractModifier : ASTModifier;
            type ASTInstantiableModifier : ASTModifier;
            type ASTExternalModifier : ASTModifier;
            type ASTImportModifier : ASTModifier;
            type ASTUsingModifier : ASTModifier;
            type ASTIncludeModifier : ASTModifier;
            type ASTReadModifier : ASTModifier;
            type ASTWriteModifier : ASTModifier;
            type ASTDefaultModifier : ASTModifier;

        abstract type ASTStatement : ASTNode;

            type ASTBreakStatement : ASTStatement;
            type ASTContinueStatement : ASTStatement;
            type ASTReturnStatement : ASTStatement;
                type ASTYieldStatement : ASTReturnStatement;
                type ASTThrowStatement : ASTReturnStatement;
            abstract type ASTBlockStatement : ASTStatement;
                type ASTLoopStatement : ASTBlockStatement;
                type ASTIfStatement : ASTBlockStatement;
                type ASTSwitchStatement : ASTBlockStatement;

            abstract type ASTExpression : ASTStatement;

                type ASTNameExpression : ASTExpression;
                abstract type ASTLiteralExpression : ASTExpression;
                    type ASTCharacterLiteral : ASTLiteralExpression;
                    type ASTIntegerLiteral : ASTLiteralExpression;
                    type ASTStringLiteral : ASTLiteralExpression;
                abstract type ASTOperatorExpression : ASTExpression;
                    abstract type ASTUnaryOperatorExpression : ASTOperatorExpression;
                        abstract type ASTIncrementExpression : ASTUnaryOperatorExpression;
                            type ASTPrefixIncrementExpression : ASTIncrementExpression;
                            type ASTPostfiIncrementExpression : ASTIncrementExpression;
                    abstract type ASTBinaryOperatorExpression : ASTOperatorExpression;
                        type ASTAddExpression : ASTBinaryOperatorExpression;
                        type ASTSubtractExpression : ASTBinaryOperatorExpression;
                type ASTDotExpression : ASTExpression;
                type ASTCallExpression : ASTExpression;

        abstract type ASTDefinition : ASTNode;

            type ASTFunctionDefinition : ASTDefinition;
                type ASTFieldDefinition : ASTFunctionDefinition;
                type ASTMethodDefinition : ASTFunctionDefinition;
            type ASTTypeDefinition : ASTDefinition;
            type ASTModuleDefinition : ASTDefinition;
            type ASTNamespaceDefinition : ASTDefinition;

            [ Description( "Definition of a local variable." ) ]
            type ASTVariableDefinition : ASTDefinition;

        abstract type ASTType : ASTNode;

            abstract type ASTCombinationType : ASTType;
                type ASTUnionType : ASTCombinationType;
                type ASTIntersectionType : ASTCombinationType;
                type ASTFunctionType : ASTCombinationType;

        type ASTCompilationUnit : ASTNode;

        private type ClausesList = ASTList< ASTClause | ASTError >;
        private type ModifiersList = ASTList< ASTModifier | ASTError >
        private type AttributesList = ASTList< ASTAttribute | ASTError >;
    }

    features Fields
    {
        field Qualifier( ASTIdentifier ) : ASTIdentifier | ASTError;

        field Name( ASTAttribute ) : ASTIdentifier;

        field Constraint( ASTConstraintClause ) : ASTExpression;

        field Value( ASTLiteralExpression ) : Literal;

        field Clauses( ASTDefinition ) : ClausesList;

        field Modifiers( ASTDefinition ) : ModifiersList;

        field Attributes( ASTDefinition ) : AttributesList;

        field Definitions( ASTCompilationUnit ) : ASTList< ASTDefinition | ASTError >;
    }
}
