
[ Program( "Compile-Flux" ) ]
module System::Compiler
{	
	features Methods
	{
		////REVIEW: shouldn't this be a single entry point with different data?
		
		[ EntryPoint( "GET/Compile/Text" ) ]
		method Compile( Code : String ) : 
		{

		}

		[ EntryPoint( "GET/Compile/Streams" ) ]
		method Compile( Code : Enumerable< TextInputStream > ) :
		{

		}

		[ EntryPoint( "GET/Compile/Files" ) ]
		method Compile( Paths : Enumerable< FilePath > ) :
		{

		}
	}
}