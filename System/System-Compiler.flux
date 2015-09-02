
//missing
// - ability to have different component naming schemes for the same types
// - parameterized aliases
// - data (variables, singletons, constants)
// - modules
// - symbols?


// - every module may extend the types it imports/includes and thus modify them
// - every module may rename the types and functions it imports/includes
// - reuse of data from other modules is really just optimization; fundamentally 


abstract type IRNode;

	abstract type IRInstruction : IRNode;
		type IRInstructionBlock : IRInstruction;

	abstract type IRType : IRNode;
		abstract type IRPredefinedType : IRType;
			object IRTopType : IRPredefinedType;
			object IRBottomType : IRPredefinedType;
		abstract type IRDerivedType : IRType;
		abstract type IRCombinationType : IRType;
			type IRFunctionType : IRCombinationType;

	type IRFunction : IRNode & NamedObject;

	abstract type IRDispatchTreeNode : IRNode;
		type IRValueArgumentTypeCheckNode : IRDispatchTreeNode;
	type IRDispatchTree;

	type IRProgram : IRNode & NamedObject;
	type IRProgramEntryPoint : IRNode;


	field ValueType( IRInstruction ) : IRType;

	field DispatchTree( IRFunction ) : mutable IRDispatchTree;

	field EntryPoints( IRProgram ) : mutable Set< IRProgramEntryPoint >;
	field Data( IRProgram ) : ;
	field Types( IRProgram ) : ;
	field Functions( IRProgram ) : ;



abstract operation CompilePhase;
	abstract operation FrontendPhase : CompilePhase;
	abstract operation IntermediatePhase : CompilePhase;
	abstract operation BackendPhase : CompilePhase;


/*

Serialization

	MyObject.To< BinaryBlob >();  or   MyObject.To< BinaryStream >();
	MyObject.To< TextBlob >();    or   MyObjet.To< TextStream >();

Deserialization

	MyBinaryBlob.To< MyObject >();
	MyTextBlob.To< MyObject >();

*/

/*

Flux is about how I want to write code.  I like modules.  I like functions.  I love types above
everything else.  I like C syntax.  I like making simple, concise statements rather than writing
complex entities that decompose into ever more fine-grained entities.  I like always-on compilation.
I like reflection.  I like hiding portability issues in the runtime environment.  I like powerful
standard libraries.

*/


/*

The Flux compiler differs from most traditional compilers in that it is both a build system and
a compiler.  Rather than leaving dependency analysis and thus incremental building to a separate tool
and being instructed by such a tool as to what to compile, the Flux compiler is itself a fully
incremental build tool that does its own dependency analysis.  This enables the compiler to do live
builds while the inputs are being edited.

Also, the compiler is built as an always-on compiler by default.  This means that compilation is not
explicitly triggered but rather runs continuously in the background and re-compiles as sources change.
*/


/*

Open Issues:
	- Entry points
	- Imports/modularity
	- Object construction
	- Program composition (is there a source representation?)


- "final" on type means "can't derive but can combine"
	- this still has issues: what if you first comine a final type and then derive from it?
	- should be enough to warrant the representation doesn't change (i.e. "sealed")
		- not if we need a way to dynamically determine the type of an instance
		- could sacrifice precision here and say TypeOf() simply may return the static type in these cases
	- maybe "final" should work in conjunction with "sealed"
		- 'Object' for example has the problem that it cannot allow fields to be added to yet subtypes must clearly allow doing so
- method without return type translates to "function X : args -> Nothing"
	- function def always has to have return type
- restrict concurrency to a) async built-in functions (node.js-style) and b) inter-program communication?


- JavaScript becomes the shell

*/

/*

There's two things you can do with types: you can derive from them or you can combine them.  Both
operations form new types based on existing types.  There are only two types in the system that
are the result of neither (i.e. are predefined types): the top and the bottom type.  The top
type is the supertype of every other type and the bottom type is the subtype of every other type.

Derivation can be prevented by declaring a type as 'final'.  Combination cannot be prevented.

In addition to combination and derivation, there is modification (as is available for any kind
of definition).  Modification adds additional semantics to a type.  It can be considered a "mixin"
operation of sorts.

*/


/*

When building hierarchies of types, the question often is whether to use intersection types or
derivation.  To stick to the kind of example traditionally found in textbooks on object-orientation,
an animal type hierarchy can be expressed in two ways:

	abstract type Animal;
		type Cow : Animal;
		type Dog : Animal;
		type Goose : Animal;

	// Or:

	type Cow;
	type Dog;
	type Goose;

	type Animal = Cow | Dog | Goose;

Which is better?  The answer is -- as it is so often: it depends.


	method Eat( Cow, Food ) {}
	method Eat( Dog, Food ) {}
	method Eat( Goose, Food ) {}

	////does this automatically make calling Eat on Animal valid?  that would be like implicitly defining functions

There's several attractive properties about the intersection type: No 

*/


/*

Types and functions are enough.  Give me a powerful type system and a powerful function model and
I'm happy.  Flux is that.

However, there's other stuff that's convenient.  But it can all be modeled on top of types and
functions.  This is what Flux does.  There's a number of convenience mechanisms modeled on top of
the underlying language of just types and functions.

-------------------

I love object-orientation.  I think .NET and C# are extremely awesome.

However, I miss the old days of procedural programming.  The days when you had just types and
functions and things seemed so much simpler.  I want that back.  But I also want all the new stuff
-- just in a way where it's still just types and functions.

Flux is that.  It's types and functions and nothing else.  But both its type system as well as
its function model are sophisticated and powerful beyond what the old procedural languages used
to give you.  Flux is fully object-oriented yet still, it's all just types and functions and you
can ...
*/

/*

There's two dimensions to every code style: readability and "mergability".  Readability is a human-oriented
dimension and as such somewhat subjective in nature.  It is a general measure of how easily the code can be
read and understood by programmers.  "Mergability" is a machine-oriented dimension that refers to how easily
modifications to the same piece of code can be merged without conflict (that then requires human intervention).

A simple example is the member initialization syntax in C++:

	MyClass()
		: MySuperClass( 1, 2, 3 ),
		  MyField1( "test" ),
		  MyField2( 1.0 )
	{
	}

As is customary, this places the comma at the end of the line.  If, however, you want to add a new member
initializer, you have to modify two lines of code even though you are really only adding one thing.

If, however, the snippet above is written as

	MyClass()
		: MySuperClass( 1, 2, 3 )
		, MyField1( "test" )
		, MyField2( 1.0 )
	{
	}

a new member initializer can easily be added by touching only a single line.  If two programmers independently
add two member initializer, the result can easily be merged whereas with the code style above there will be
a conflict requiring manual resolution.

Additionally, the style is arguably no less readable (if not more readable, in fact).

*/

/*

While for the sake of reflection, it may make sense to create dispatcher functions that are as general as Object->Object,
using them for every normal function call does not make sense and will be very slow.  Generally, the compiler should
emit a separate dispatcher for every "entry point" into a generic function.  Or the single dispatcher should have a
parameter to quickly jump into specific subsections of the dispatch tree.

*/

/*

Development Environment:

- Can comment on arbitrary lines of code; comments saved in repo and versioned like any other code
- Always-on compiler; saving immediately updates everything including tests
- Always-on program; can call all entry points at all times
- Simple, Sublime-like editing experience designed for hands always on keyboard
- Entire environment comes as a single .html page
- No local storage

*/

////NOTES: the compiler should be able to work iteratively


{
	  Name : "Foobar"
	, Sources :
	[
		  "foo.flux" // local file
		, "http://www.foobar.com/foo" // remote dependency (library or direct source depending on mime-type)
		, "package://foobar" // from package repo
	]
	, EntryPoints
	{
		"Foobars" : { "Get" : "GetFoobars", "Put", "CreateFoobar", "Delete" : "DeleteFoobar", "Update" : "UpdateFoobar" }
	}
}


Foobar
	is sys:Program;
	sys:Includes "foo.flux";
	sys:Includes "http://www.foobar.com/foo";
	sys:Includes "package://foobar";
	sys:HasEntryPoint .

GetFoobars
	is sys:EntryPoint.



module MyApp::Tasks
{
	features Types
	{
		type Task;
		type TaskList;

		type TaskID = NonNegative< Integer >;
	}

	features Fields
	{
		field ID( Task ) : TaskID;
		mutable field Title( Task ) : String;

		field Tasks( TaskList ) : Collection< Task >;
	}

	features Methods
	{
		method To< String >( Task ) : String
		{
			return "Task {0}: {1}"
				.ExpandWith
				(
					  Task.ID
					, Task.Title
				);
		}

		iterator method Tasks!( TaskList ) : Task
		{
			//.....
		}

		method FindTask( TaskList, TaskID ) : Optional< Task >
		{
			loop
			{
				local Task := TaskList.Tasks!;
				if ( Task.ID == TaskID )
					return Task;
			}
		}

		method AddTask( TaskList, Task )
			requires !TaskList.Contains( Task )
			ensures TaskList.Contains( Task )
		{
		}
	}
}



program Flux::Compiler
{
	include module System::Compiler;////more duplication (from build system)

	////messages stuff is REST-style; functions exposed as REST APIs
	////"OS" has a routing table
	////compiler exposed as REST API
	message XYZ;

	[ Message( "Post", "Compile" ) ]
	export method Compile( Program ) : XXX;////more duplication
}

module Flux::Compiler
{
	features Methods
	{
		[ EntryPoint( Post, "Program" ) ]
		method NewProgram() : IRProgram
		{

		}
	}
}

module System::Utilities::Parsing::AST
{
	features Imports
	{
		import type ParseRegion;
	}

	features Types
	{
		[ Description( "A node in an Abstract Syntax Tree (AST)." ) ]
		abstract type ASTNode;

			[ Description( "A node that represents a region of source code that could not be successfully parsed." ) ]
			abstract type ASTError : ASTNode;

			[ Description( "A list of sucessive syntactic elements." ) ]
			abstract type ASTList< ASTNode > : ASTNode;
	}

	features Fields
	{
		[ Description( "The region in source code covered by the AST node." ) ]
		field Region( ASTNode ) : ParseRegion;
	}
}





[ EntryPoint( "Put", "Programs" ) ]////perform cross-program communication by calling external functions marked as EntryPoints?
method NewProgram();
method AddSource();
method AddOutput();
method SetSettings();
method BuildProgram();

//// foundations for a build system entirely build around hashes; used by the compiler
module System::Builder
{

}



module System::Compiler::Services::Lookup
{

}

module System::Compiler::Services::Mangling
{

}


abstract type ComputerLanguage : Language;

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



method GenerateDispatcher( IRFunction, PossibleArgumentTypes : List< IRType > ) : IRFunction
{
	
}



	////given that we can easily add fields to everywhere, maybe there's no good
	////reason for the semantic analysis phase not to store additional semantic
	////data on the ASTs instead of making it a purely read-only structure
module System::Compiler::Passes::Translate
{
	features Types
	{
		abstract type SemanticAnalyzer;
	}

	features Methods
	{
		abstract method Translate( ProgrammingLanguage, ASTNode, );
	}
}

module System::Compiler::Passes::Emit
{
	features Types
	{
		abstract type CodeGenerator;
	}

	features Methods
	{
		[ Description( "Emit code for v:IRNode in the given language." ) ]
	   	abstract method Emit( ComputerLanguage, IRNode, CodeGenerator );

	   	method Emit( ComputerLanguage, IRProgram, CodeGenerator )
	   	{

	   	}
	}
}

module System::Compiler::Passes::Emit::JavaScript
{
	features Types
	{
		type JavaScriptCodeGenerator : TextCodeGenerator;
	}
	features Methods
	{
		[ Description( "Emit JavaScript for the given function." ) ]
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
		method Parse( Language, InputStream ) : ASTCompilationUnit;

		method CollectImplementations( IRProgram, ASTCompilationUnit );

		method Translate();

		method Emit();
	}
}



//-----------------------------------------------------------------------------
// Flux:
method FirstMethod()
{
}
// JavaScript
function FirstMethod()
{
}

//-----------------------------------------------------------------------------
// Flux:
method FirstMethod( Object )
{
}
// JavaScript
function FirstMethod()
{
}

//-----------------------------------------------------------------------------
// Flux:
abstract type MyBaseType;
	type MyInstantiableTypeA : MyBaseType;
	type MyInstantiableTypeB : MyBaseType;

method MyMethod( Boolean )
{
}
method MyMethod( Integer )
{
}
method MyMethod( MyInstantiableTypeB )
{
}
// JavaScript
var typeID_Boolean = 0;
var typeID_Integer = 1;
var type_Boolean = {};
var type_Integer = {};

function RT_IsA( object, type )
{
	//...
}
function PROG_MyMethod()
{
	var typeofArgument0 = typeof( arguments[ 0 ] );

	if ( arguments[ 0 ] === true || arguments[ 0 ] === false )
		;
	else if ( RT_IsA( arguments[ 0 ].__Type, type_Integer ) )
		;
}




type TMProjectParser;

method Initialize( mutable TMProjectParser, ProjectPath : String )
{
}

iterator method RelativePaths!( TMProjectParser ) : String
{
	return! "newapp/app";
}