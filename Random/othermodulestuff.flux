
module A
{
	type Foo;
}

module B
{
	// Creates imports bound to actual implementations.
	// Multiple usings for the same module can be present throughout
	// a program.
	using module A;
}
