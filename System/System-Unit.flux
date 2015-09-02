[ Description( "" )
	Copyright( "Copyright (C) 2012 M&R Enterprises"
	Author( "M&R Enterprises" ) 
	License( "Permission is hereby granted, free of charge, to any person obtaining a copy of this software "
					 "and associated documentation files (the "Software"), to deal in the Software without restriction, "
					 "including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, "
					 "and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, "
					 "subject to the following conditions:\n"
					 "\n"
					 "The above copyright notice and this permission notice shall be included in all copies or substantial "
					 "portions of the Software.\n"
					 "\n"
					 "THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
					 "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
					 "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
					 "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
					 "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

////REVIEW: if anywhere at all, this should be in System.Utilities
module System::Unit
{
	features Types
	{
		abstract type Unit;
			
			abstract type Mass : Unit;
			abstract type Length : Unit;
			abstract type Speed : Unit;
			abstract type Velocity : Unit;
			abstract type SurfaceArea : Unit;

			abstract type MetricUnit : Unit;

				type Metre< Number > : Number & MetricUnit & Length;

			abstract type CustomaryUnit : Unit;

				type Foot< Number > : Number & CustomaryUnit & Length;

		abstract type UnitPrefix;

			abstract type MetricUnitPrefix : UnitPrefix;

				type Yotta< MetricUnit > : MetricUnit & MetricUnitPrefix;
				type Zetta< MetricUnit >;
				type Exa< MetricUnit >;
				type Peta< MetricUnit >;
				type Tera< MetricUnit >;
				type Giga< MetricUnit >
				type Mega< MetricUnit >;
				type Kilo< MetricUnit >;
				type Hecto< MetricUnit >;
				type Deca< MetricUnit >;
				type Deci< MetricUnit >;
				type Milli< MetricUnit >;
				type Micro< MetricUnit >;
				type Nano< MetricUnit >;
				type Pico< MetricUnit >;
				type Femto< MetricUnit >;
				type Atto< MetricUnit >;
				type Zepto< MetricUnit >;
				type Yocto< MetricUnit >;
	}

	features Methods
	{
		features Conversions To Numbers
		{
			method To< Number >( Mega ) : Number
			{
				return Mega * 10^6;
			}

			method To< Number >( Kilo ) : Number
			{
				return Kilo * 10^3;
			}
		}

		features Conversions Between Units
		{
			method To< Metre >( Foot ) : Metre
			{
				return Foot * 0.9144;
			}

			method To< Foot >( Metre ) : Foot
			{
				return Metre * 0.3048;
			}			
		}
	}
}
