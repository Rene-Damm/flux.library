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

module System::Type
{
	features Types
	{
		[ Description( "An object that represents and describes a type at runtime." ) ]
		abstract type Type;

			abstract type ModifiedType : Type;

				abstract type SealedType : ModifiedType;
				abstract type AbstractType : ModifiedType;
				abstract type SingletonType : ModifiedType;
				abstract type MutableType : ModifiedType;
				abstract type ImmutableType : ModifiedType;
				abstract type InstantiableType : ModifiedType;
				abstract type ParameterizedType : ModifiedType;////ugh.... no!!!!!

			[ Description( "A binary combination of types." ) ]
			abstract type CombinationType : Type;////REVIEW: should this be "CombinedType"

				type UnionType : CombinationType;
				type IntersectionType : CombinationType;
				type TupleType : Type;
				type InstancedType : Type;

			abstract type DerivedType : Type;

				type NamedType : DerivedType & Traits::Named;
				type VariableType : DerivedType;

			////REVIEW: cannot be a derived type or the 'final' rule is in trouble
			type DependentType : Type;

			abstract type PrimitiveType : Type;

				[ Description( "The topmost type of the type hierarchy.  Every other type is directly or indirectly based on this type." ) ]
				[ Note( "Corresponds to {{{Type<Object>}}}." ) ]
				final sealed object TopType : PrimititiveType;

				[ Description( "The bottommost type of the type hierarchy.  Every other type is directly or indirectly a supertype of this type." ) ]
				final sealed object BottomType : PrimitiveType;
	}

	features Fields
	{
		[ Description( "The type that the given new type is based on." ) ]
		field BaseType( InstancedType | AbstractType | SingletonType | MutableType | ImmutableType | DerivedType | DependentType ) : Type;

		field Operands( CombinationType ) : Type[ 2 ];

		field Instance( SingletonType ) : Object;

		field Predicate( DependentType ) : Object -> Boolean;

		field Parameters( ParameterizedType ) : ;
	}

	features Methods
	{
		external method TypeOf( Object ) : Type;
		external method TypeOf< T >() : Type;

		method LeftType( CombinationType ) : Type
		{
			return CombinationType.Types[ 0 ];
		}

		method RightType( CombinationType ) : Type
		{
			return CombinationType.Types[ 1 ];
		}

		method To< String >( SealedType ) : MutableString
		{
			return "sealed " + SealedType.BaseType;
		}

		method To< String >( SingletonType ) : MutableString
		{
			return "singleton " + SingletonType.BaseType;
		}

		////REVIEW: should subtype tests be implemented by the runtime?

		method IsSubtypeOf( A : Type, B : Type ) : Boolean
		{
			return A.IsSameObjectAs( B );
		}

		method IsSubtypeOf( A : Type, B : UnionType ) : Boolean
		{
			return A.IsSubtypeOf( B.LeftType ) && A.IsSubtypeOf( B.RightType );
		}

		method IsSubtypeOf( A : Type, B : IntersectionType ) : Boolean
		{
			return A.IsSubtypeOf( B.LeftType ) || A.IsSubtypeOf( B.RightType );
		}

		method IsSubtypeOf( A : Type, B : DependentType ) : Boolean
		{
			return A.IsSubtypeOf( B.BaseType ) && B.Predicate( A );
		}
	}
}
