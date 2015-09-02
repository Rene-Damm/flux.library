[ Description( "" ) ]
[ Copyright( "Copyright (C) 2012-2015 Rene Damm" ]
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

module System::Objects
{
	features Types
	{
		[ Description( "The toplevel type which all other types are based on." ) ]
		abstract sealed type Object;

		////REVIEW: move 
		[ ]
		object Global;

		////REVIEW: Move!
		type Literal = Boolean | Byte | Integer | Float | Double | String;
	}

	features Fields
	{
		////REVIEW: rename to HashCodeOf?
		////REVIEW: move hashing elsewhere?
		external field HashCode( Object ) : Integer;
	}
 
	features Methods
	{
		method New< instantiable mutable T : Object >() : mutable T
		{
			return object : T;
		}
		
		method New< instantiable immutable T : Object >() : T
		{
			return object : T;
		}
		
		[ Description( "Return v:True if the given object is of type t:T." ) ]
		sealed external method IsA< T : Object >( Object ) : Boolean;
		
		[ Description( "Return v:True if both values physically represent the same object." ) ]
		sealed external method IsSameObjectAs( A : Object, B : Object ) : Boolean;

		[ Description( "Cast the given v:Object into an object of type t:T." ) ]
		[ Throws< InvalidCastException >( "" ) ]
		[ Details( "This method only works if v:Object is compatible with type t:T. It will not convert the "
		           "object. To convert the object, use f:To." ) ]
		sealed external method AsA< T : Object >( Object ) : T;

		[ Description( "Try to cast the given v:Object into an object of type t:T." ) ]
		[ Details( "If v:Object is not of type t:T, the result is v:Nothing." ) ]
		[ Returns( "A value of type t:T or v:Nothing if v:Object is not of type t:T." ) ]
		sealed external method MayBeA< T : Object >( Object ) : Optional< T >;

		[ Description( "Convert the given v:Object to a value of the given type t:T." ) ]
		[ Note( "A conversion with a matching signature must be defined or a compile-time error will result." ) ]
		[ Example( () =>
			// Evaluates to "1".
			1.To< String >; ) ]
		abstract method To< T : Object >( Object ) : T;
		
		[ Description( "Perform a downcast." ) ]
		sealed external method To< Target : Source, Source : Object >( Source ) : Target;

		[ Description( "" ) ]
		sealed method< T : Object >( T ) : T
		{
			return T;
		}
		
		////REVIEW: is it good to define equality this high up in the type hierarchy?  better to have a Comparable or Equatable trait?

		[ Description( "Compare two objects for equality." ) ]
		[ Detail( "By default, two objects are considered equal only if they are in fact the same object. "
				  "This may be defined differently for specific types, however." ) ]
		method \==( A : Object, B : Object ) : Boolean
		{
			return ( A.IsSameObjectAs( B ) );
		}

		[ Description( "Compare two objects for inequality." ) ]
		[ Note( "This method cannot be specialized on; it is always the inverse of f:\== equality.  To "
				"define custom equality tests, override f:\==." ) ]
		sealed method \!=( A : Object, B : Object ) : Boolean
		{
			return !( A == B );
		}
	}
}
