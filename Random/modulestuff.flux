

// Two basic approaches:
// 1. Keep everything from a module in the module.  If you want to use anything from the module
//	  (either for just straight up using it or for extending it), you have to reference it
//	  explicitly as coming from the module.
// 2. Bring stuff from used modules into the current module.
//
// The first approach is "safer" but just cumbersome.


module A
{
	private type InternalType;

	////REVIEW: how are private methods handled with respect to dispatching?
	private method InternalStuff()
	{
	}

	// Every method that takes arguments is safe because of specialization.
	// If two methods have the same specificity, there is a clear error.
	// However, for nullary methods, things are less clear.  If we go purely
	// by specificity, it means that no two modules can have nullary methods
	// with the same name.  In practice, this means that having non-private
	// helper methods without arguments is dangerous.
	method DoSomething()
	{
	}
}

module B
{
	// Must not clash with InternalType from module A
	private type InternalType;

	// Must not clash with InternalStuff() from module A
	private method InternalStuff()
	{
	}
}

module C
{
	import module A;
}



module AA
{
	method SomeMethod( Object )
	{
	}
}

module BB
{
	import module AA;

	// 'private' here doesn't make sense.  The method is already public and privately
	// specializing on an already public method doesn't make sense.
	private method SomeMethod( Integer )
	{
	}
}


module AAA
{
	method SomeMethod( Object )
	{
	}

	//equally nonsense
	private method SomeMethod()
	{
	}
}

module BBB
{
	import module AAA;
}
