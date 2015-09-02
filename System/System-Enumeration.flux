
////REVIEW: this is just too confusing when coexisting with 'Enumerable'; one concept must be renamed

module System::Enumeration
{
	features Types
	{
		[ Description( "Abstract supertype for type hierarchies that are used like enumerations." )
		  Example( "abstract type DamageType : Enumeration;\n"
				   "    object MagicDamage : DamageType;\n"
				   "    object MeleeDamage : DamageType;\n" )
		  Note( "Enumerations defined in this way can always be freely extended by defining new "
				"singletons derived from the enumeration type (except if the type is defined as "
				"c:sealed).  If, on the other, such extensibility is not desired, it is better "
				"to define enumerations using the 'OR' operator.  As, for example, in "
				"{{{type Boolean = True | False;}}}." ) ]
		abstract type Enumeration;

			[ Description( "Abstract supertype for enumerations that are used as flags." ) ]
			abstract type Flags : Enumeration;
	}

	features Methods
	{
		method To< String >( Enumeration ) : String
		{
			return TypeOf( Enumeration ).XXXX;
		}
	}
}
