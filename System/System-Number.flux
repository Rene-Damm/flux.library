[ Description( "Basic numeric types and their functions." ) ]
[ Copyright( "Copyright (C) Rene Damm" ]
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

module System::Number
{
	features Types
	{
		[ Description( "Abstract supertype of types that represent numeric values." ) ]
		abstract immutable type Number;

			final sealed immutable type Byte : Number & Ordered< Byte >;
		
			[ Description( "A 32-bit signed integral value." ) ]
			final sealed immutable type Integer : Number & Ordered< Integer >;

			[ Description( "A 64-bit signed integral value." ) ]
			final sealed immutable type Long : Number & Ordered< LongInteger >;
			
			[ Description( "A 32-bit signed floating-point value." ) ]
			final sealed immutable type Float : Number & Ordered< Float >;

			final sealed immutable type Double : Number & Ordered< Double >;

		type Empty< Range > : Range
			when Range.Min == Range.Max;

		[ Description( "Dynamic type for positive numbers; based on f:IsPositive." ) ]
		type Positive< Number > : Number
			when IsPositive;
			
		[ Description( "Dynamic type for negative numbers; based on f:IsNegative." ) ]
		type Negative< Number > : Number
			when Number.IsNegative;
			
		type NonNegative< Number > : Number 
			when !Number.IsNegative;

		type Count = Unsigned< Integer >;
		
		type Zero< Number > : Number
			when Number.IsZero;

		type One< Number > : Number
			when Number.IsOne;

		type Ranged< A : Number, B : Number > : Number
			when Number >= A && Number <= B;

		[ Description( "A number that is between zero and one." ) ]
		type Normalized< Number > = Ranged< Zero< Number >, One< Number > >;

		type Units::Seconds< Number > : Number
			when True;

		type Units::Milliseconds< Number > : Number
			when True;
	}
	
	features Fields
	{
	}
	
	features Methods
	{
		features Defaults
		{
			method Default< Byte >() : Byte
			{
				return 0b;
			}

			method Default< Integer >() : Integer
			{
				return 0;
			}
			
			method Default< Float >() : Float
			{
				return 0.0f;
			}

			method Default< Double >() : Double
			{
				return 0.0d;
			}

			method Default< Range >() : Range
			{
				return Empty< Range >;
			}
		}
		
		features Creation
		{
			[ Description( "Return a range where both the lower and the upper bound are inclusive." ) ]
			method New< Range< Number > >( Min : Number, Max : Number ) : Range< Number >
				requires Min <= Max
			{
				////REVIEW: put inclusive? in type?
				return object : Range< Number >
				{
					  Min = Min
					, Max = Max
					, MinInclusive = True
					, MaxInclusive = False
				};
			}
		}

		features Operators
		{
			[ Description( "Add the two given integers." ) ]
			external sealed method \+( A : Integer, B : Integer ) : Integer;
						
			[ Description( "Add the two given floats." ) ]
			external sealed method \+( A : Float, B : Float ) : Float;

			[ Description( "Add the given t:Integer and t:Float." ) ]
			external sealed method \+( A : Integer, B : Float ) : Float;
			
			[ Description( "Add the given t:Float and t:Integer." ) ]
			external sealed method \+( A : Float, B : Integer ) : Float;
			
			[ Description( "Subtract the two given integers." ) ]
			external sealed method \-( A : Integer, B : Integer ) : Integer;
						
			[ Description( "Subtract the two given floats." ) ]
			external sealed method \-( A : Float, B : Float ) : Float;

			[ Description( "Subtract the given t:Integer and t:Float." ) ]
			external sealed method \-( A : Integer, B : Float ) : Float;
			
			[ Description( "Subtract the given t:Float and t:Integer." ) ]
			external sealed method \-( A : Float, B : Integer ) : Float;
			
			[ Description( "Multiply the two given integers." ) ]
			external sealed method \*( A : Integer, B : Integer ) : Integer;
						
			[ Description( "Multiply the two given floats." ) ]
			external sealed method \*( A : Float, B : Float ) : Float;

			[ Description( "Multiply the given t:Integer and t:Float." ) ]
			external sealed method \*( A : Integer, B : Float ) : Float;
			
			[ Description( "Multiply the given t:Float and t:Integer." ) ]
			external sealed method \*( A : Float, B : Integer ) : Float;
			
			[ Description( "Return the negated value of v:Integer." ) ]
			external sealed method \-( Integer ) : Integer;
			
			[ Description( "return the negated value of v:Float." ) ]
			external sealed method \-( Float ) : Float;
			
			method \+< Number >( A : Span< Number >, B : Span< Number > ) : Span< Number >
			{
				return New< Span< Number > >( Minimum( A.Left, B.Left ), Maximum( A.Right, B.Right ) );
			}
		}
		
		features Predicates
		{
			[ Description( "Return v:True if the given v:Number is less than zero." )
			  SeeAlso( "IsZero" ) ]
			abstract method IsNegative( Number ) : Boolean;
			
			abstract method IsPositive( Number ) : Boolean;

			abstract method IsZero( Number ) : Boolean;

			abstract method IsBetween( N : Number, A : Number, B : Number ) : Boolean;

			abstract method IsInRange( N : Number, A : Number, B : Number ) : Boolean;

			[ Description( "Return v:True if the given v:Integer is less than zero." ) ]
			method IsNegative( Integer ) : Boolean
			{
				return ( Integer < 0 );
			}

			[ Description( "Return v:True if the given v:Foat is less than zero." ) ]
			method IsNegative( Float ) : Boolean
			{
				return ( Float < 0 );
			}

			method IsNegative( Span ) : Boolean
			{
				return ( Span.Min > Span.Max );
			}
			
			method IsPositive( Integer ) : Boolean
			{
				return ( Integer > 0 );
			}
			
			method IsPositive( Float ) : Boolean
			{
				return ( Float > 0 );
			}
						
			method IsZero( Integer ) : Boolean
			{
				return ( Integer == 0 );
			}
			
			method IsZero( Float, Epsilon : Float = 0.0001 ) : Boolean
			{
				//// TODO
				throw object : NotImplementedException;
			}
						
			[ Description( "Return o:True if v:N is greater than v:A and less than v:B." ) ]
			method IsBetween( N : Integer, A : Integer, B : Integer ) : Boolean
				requires A <= B
			{
				return ( N > A && N < B );
			}

			[ Description( "Return o:True if v:N is greater than or equal to v:A and less than or equal to v:B." ) ]
			method IsInRange( N : Integer, A : Integer, B : Integer ) : Boolean
				requires A <= B
			{
				return ( N >= A && N <= B );
			}

			////REVIEW: enough to be comparable; doesn't need to be a number
			method IsInRange< Number >( Number, Range< Number > ) : Boolean
			{
				if ( Range.MinInclusive && Range.MaxInclusive )
					return ( N >= Range.Min && N <= Range.Max );	

				if ( !Range.MinInclusive && Range.MaxInclusive )
					return ( N > Range.Min && N <= Range.Max );

				if ( Range.MinInclusive && !Range.MaxInclusive )
					return ( N >= Range.Min && N < Range.Max );

				return ( N > Range.Min && N < Range.Max );
			}
			
			method IsEmpty( Span ) : Boolean
			{
				return ( Span.Min == Span.Max );
			}
			
			method IsZero( Span ) : Boolean
			{
				return ( Span.Min.IsZero && Span.Max.IsZero );
			}
		}
		
		features Conversions
		{
			[ Description( "Convert the given v:Integer to a t:String." ) ]
			external method To< String >( Integer ) : String;
			
			[ Description( "Convert the given v:Float to a t:String." ) ]
			external method To< String >( Float ) : String;

			method To< Integer >( Byte ) : Integer
			{
				return Byte;
			}

			method To< Double >( Float ) : Double
			{
				return Float;
			}

			[ Description( "Return a representation like '[1-2]' of the range." ) ]
			[ Detail( "A '[' bracket on the lower bound means inclusive, a ']' bracket exclusive.  A ']' bracket on the upper "
					  "bound means inclusive, a '['  bracket exclusive." )]
			method To< String >( Range ) : String
			{
				return "{0}{1}-{2}{3}"
					.ExpandWith
					(
						  Range.MinInclusive ? '[' : ']'
						, Range.Min
						, Range.Max
						, Range.MaxInclusive ? ']' : '['
					);
			}
		}
		
		features Math
		{
			method AbsoluteValue( Integer ) : Integer
			{
				if ( Integer < 0 )
					return ( - Integer );
				
				return Integer;
			}
			
			method Maximum( A : Integer, B : Integer ) : Integer
			{
				if ( A > B )
					return A;
				else
					return B;
			}
			
			method Minimum( A : Integer, B : Integer ) : Integer
			{
				if ( A < B )
					return A;
				else
					return B;
			}

			method Normalize( Float ) : Normalized< Float >
			{
				throw object : NotImplementedException;
			}

			method Normalize( Double ) : Normalized< Double >
			{
				throw object : NotImplementedException;
			}
		}
		
		features Iterators
		{
			[ Description( "Iterate v:Count times." )
			  Example( "// Log the message \"Loop!\" ten times:\n"
					   "loop ( 10.Times! )\n"
					   "{\n"
					   "    Log( \"Loop!\" );\n"
					   "}" ) ]
			iterator method Times!( once Count : NonNegative< Integer > ) : Integer
			{
				local N := Count;
				loop
				{
					if ( N > 0 )
						yield N;

					-- N;
				}
			}
			
			[ Description( "" )
			  Example( "// Print the numbers 1 to 10 to the log.\n" 
					   "loop Log( 1.UpTo!( 10 ) );" ) ]
			iterator method UpTo!( once From : Integer, once To : Integer, once Step := 1 ) : Integer
				requires From <= To
			{
				local N := From;
				loop
				{
					if ( N <= To )
						yield! N; ////REVIEW: use 'return!' instead of 'yield!'??
						
					N += Step;
				}
			}
						
			iterator method DownTo!( once From : Integer, once To : Integer, once Step := 1 ) : Integer
				requires From >= To
			{
				local N := From;
				loop
				{
					if ( N >= To )
						yield N;
						
					N -= Step;
				}
			}
			
			[ Description( "Iterator that counts up forever." ) ]
			[ Example( () =>
				{
					// Dump all elements of a list.
					loop
					{
						Print( "{0} = {1}".ExpandWith( 0.Up!, List.Elements! ) );
					}
				} ]
			iterator method Up!( once From : Integer, once Step := 1 ) : Integer
			{
				local N := From;
				loop
				{
					yield N;
					N += Step;
				}
			}
			
			iterator method Down!( once From : Integer, once Step := 1 ) : Integer
			{
				local N := From;
				loop
				{
					yield N;
					N -= Step;
				}
			}
			
			[ Description( "Iterator that returns an ininite number of random integers." ) ]
			[ Example( () =>
				{
					// Print 10 random numbers.
					loop
					{
						10.Times!;
						Print( Random!< Integer > );
					}
				} ]
			  See( "f:Global.RandomIntegers" ) ]
			iterator method Random!< Integer >() : Integer
			{
				loop
				{
					yield ReadNext( Global.RandomIntegers );
				}
			}
		}
	}
}
