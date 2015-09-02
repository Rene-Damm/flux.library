[ Description( "" )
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
           "THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
		   "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
		   "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
		   "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

////REVIEW: No!  Remove this.  No symbol table structures in the IR.
module System::Compiler::IR::Symbols
{
	features Types
	{
		[ Description( "A symbol is a name introduced in a specific scope." ) ]
		[ Details( "Symbols are always fully qualified." ) ]
		type IRSymbol : Traits::Named & String;

		type IRDefinition = IRType | IRFunction | IRModule;////REVIEW: module really needed?

		[ Description( "A binding joins a symbol with one or more definitions." ) ]
		type IRBinding;

		abstract type IRVisibility;

			object IRVisibility::Public;
			object IRVisibility::Protected;
			object IRVisibility::Private;

		////REVIEW: where is this really used in the IR?
		[ Description( "A scope provides a context for introducing symbols as well as for collecting bindings." ) ]
		type IRScope : NAryTreeNode< IRScope >;

		////REVIEW: this is really a utility; shouldn't be a permanent IR node at all
		type IRSymbolTable : Map< IRSymbol, IRBinding >;
	}

	features Fields
	{
		[ Description( "Scope in which the symbol is introduced." ) ]
		[ Details( "Starting from this scope, the symbol may be imported into other scopes." ) ]
		field Scope( IRSymbol ) : IRScope;

		field Symbol( IRBinding ) : IRSymbol;

		[ Description( "Visibility of the binding with respect to its scope." ) ]
		[ Description( "If a scope can be accessed from outside (a block scope inside a function, for example, cannot), "
		               "a binding's visibility determines whether " ) ]
		field Visibility( IRBinding ) : IRVisibility;

		field Definitions( IRBinding ) : mutable Set< IRDefinition >;

		////REVIEW: this isn't very elegant but I think it points somewhere in the right direction
		[ Description( "" ) ]
		field PositionalValueBindings( IRBinding ) : List< IRBinding >;
		field PositionalTypeBindings( IRBinding ) : List< IRBinding >;

		field Bindings( IRScope ) : mutable Set< IRBinding >;

		field ScopeStack( IRSymbolTable ) : mutable Stack< IRScope >;
	}

	features Methods
	{
		method PushScope( IRSymbolTable, IRScope )
			requires !IRSymbolTable.IsScopeOnStack( IRScope )
		{

		}

		method PopScope( IRSymbolTable ) : IRScope
			requires !IRSymbolTable.IsInToplevelScope
		{

		}
	}
}



		type IRDefinition = IRType | IRFunction | IRModule;

		[ Description( "A binding joins a symbol to a definition." ) ]
		type IRBinding< IRDefinition >;

		type IRScope;

		type IRNamespace;