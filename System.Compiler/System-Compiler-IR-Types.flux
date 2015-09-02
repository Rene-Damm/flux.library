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

module System::Compiler::IR::Types
{
	features Types
	{
		abstract type IRType;

			////REVIEW: rename to primitive types
			[ Description( "Predefined types form the basis from which all other types are built." ) ]
			abstract type IRPredefinedType : IRType;

				object IRTopType : IRPredefinedType;
				object IRBottomType : IRPredefinedType;

			abstract type IRCombinationType : IRType;

				type IRUnionType : IRCombinationType;
				type IRIntersectionType : IRCombinationType;
				type IRTupleType : IRCombinationType;
				type IRFunctionType : IRCombinationType;

			[ Description( "A type that derives from an existing one." ) ]
			abstract type IRDerivedType : IRType;

				type IRNamedType : IRDerivedType & Traits::Named;
				type IRDependentType : IRDerivedType;
				type IRVariableType : IRDerivedType;
				type IRInstancedType : IRDerivedType;
				
				[ Description( "A type that redirects to another type." ) ]
				[ Details( "The reason that aliases are represented as full types in their own right is "
				           "that they may be parameterized and are thus able to actually alias a wide variety "
				           "of types rather than just a single one." ) ]
				type IRAliasType : IRDerivedType;

		[ Description( "Any type is a parameterized type if it has type parameters." ) ]
		type IRParameterizedType : IRType
			when !IRType.Parameters.IsEmpty;

		[ Description( "Any type is a singleton type if it is tied to a singleton data instance." ) ]
		type IRSingletonType : IRType
			when IRType.Singleton != Nothing;
	}

	features Fields
	{
		[ Description( "List of slots defined on the type." ) ]
		[ Details( "Regardless of what kind of type it is, all objects that are instanced from a type that is a "
		           "a subtype is guaranteed to thave these slots defined (except for those removed by the optimizer)." ) ]
		field Slots( IRType ) : mutable Set< IRDataSlot >;

		[ Description( "Singleton instance of the type." ) ]
		field Singleton( IRType ) : Optional< IRData >;

		[ Description( "List of type parameters if the type is a parameterized type." ) ]
		field Parameters( IRType ) : List< IRVariableType >;
	}

	features Methods
	{
		abstract method IsSubtypeOf( SuperType : IRType, SubType : IRType ) : Boolean;

		[ Description( "Everything is a subtype of v:TopType." ) ]
		method IsSubtypeOf( IRType, IRTopType ) : True
		{
			return True;
		}

		[ Description( "v:BottomType is a subtype of everything." ) ]
		method IsSubtypeOf( BottomType, IRType ) : True
		{
			return True;
		}

		[ Description( "Handle the identity case.  Any type is a subtype of itself." ) ]
		method IsSubtypeOf( SuperType : IRType, SubType : IRType ) : Boolean
			when SuperType.IsSameAs( SubType )
		{
			return True;
		}

		abstract method Derive< IRDerivedType >( BaseType : IRType ) : IRDerivedType;

		method Derive< IRDependentType >( BaseType : IRType, Constraint : IRFunction ) : IRDependentType
		{
		}

		method Derive< IRInstancedType >( BaseType : IRType, Arguments : Enumerable< IRType > ) : IRInstancedType
			requires BaseType.IsParameterized
		{

		}

		abstract method CombineInto< IRCombinationType >( LeftType : IRType, RightType : IRType ) : IRCombinationType;

		method CombineInto< BooleanCombination : IRIntersectionType | IRUnionType >( LeftType : IRType, RightType : IRType ) : BooleanCombination
		{
		}
	}
}