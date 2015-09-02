[ Description( "" )
[ Copyright( "Copyright (C) 2012-2014 Rene Damm" ]
[ Author( "Rene Damm" ) ]
[ License( "Permission is hereby granted, free of charge, to any person obtaining a copy of this software "
		   "and associated documentation files (the \"Software\"), to deal in the Software without restriction, "
		   "including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, "
		   "and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, "
		   "subject to the following conditions:\n"
		   "\n"
		   "The above copyright notice and this permission notice shall be included in all copies or substantial "
		   "portions of the Software.\n"
		   "\n"
		   "THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
		   "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
		   "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
		   "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

module System::Compiler::Parsing
{
	features Imports
	{
		import module System::Compiler::AST;

		import type ParseableInputStream<>;
		import type ParseResult<>;

		import method IsAtEnd( Scanner ) : Boolean;
		import method NoMatch<,>( Scanner ) : ParseResult<,>;

		import method New< ParseRegion >( NonNegative< Integer >, NonNegative< Integer > );
	}

	features Types
	{
		private type Scanner = ParseableInputStream< char >;

		type Compiler::ParserState;
	}

	features Fields
	{
	}

	features Methods
	{
		[ Description( "" ) ]
		method ParseModifier( mutable Scanner, mutable Compiler::ParserState ) : ParseResult< ASTModifier >
			requires !Scanner.IsAtEnd
		{
			local SavedPosition := Scanner.Position;
			local Result : Optional< ASTModifier > = Nothing;
			local method Region() : ParseRegion
			{
				return New< ParseRegion >( SavedPosition, Scanner.Position );
			}

			local FirstCharacter := Scanner.Next;
			switch ( FirstCharacter )
			{
				case 'i':
					if (    Scanner.Match( "mmutable" ) 
						 && Scanner.NextIsWordSeparatorOrEOF )
						Result = Action< ASTImmutableModifier >( ... );
						Result = object : ASTImmutableModifier { Region = Region };
					break;

				case 'a':
					if (    Scanner.Match( "bstract") )
						 && Scanner.NextIsWordSeparatorOrEOF )
						Result = object : ASTAbstractModifier { Region = Region }: 
			}

			return Result;
		}

		method ParseDefinition( mutable Scanner, mutable Compiler::ParserState ) : ParseResult< ASTDefinition >
		{

		}
	}
}

[ Description( "Semantic actions invoked while parsing." ) ]
module System::Compiler::Parsing::Actions
{
	features Imports
	{
		import type ASTImmutableModifier;
	}

	features Types
	{
		abstract type ParserActions;
			type ParserActions::CreateAST : ParserActions;
	}

	features Methods
	{
		method Action< ASTModifier >( ParserActions::CreateAST, SourceRegion, ParserState )
		{

		}
	}
}