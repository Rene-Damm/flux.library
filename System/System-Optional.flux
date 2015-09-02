[ Description( "" ) ]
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
		   "THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT "
		   "LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN "
		   "NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, "
		   "WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE "
		   "SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE." ) ]

module System::Optional
{
	features Types
	{
		[ Description( "Object that is used to denote the absence of a meaningful value." ) ]
		[ Note( "The type c:() is an alias for type t:Nothing." ) ]
		final sealed immutable object Nothing;
						
		[ Description( "Indicates an optional value of type t:Object." )
		  Example( "field Parent( Node ) : Optional< Node >;" ) ]
		type Optional< Object > = Object | Nothing;

		////REVIEW: Replace 'Nothing' with 'None'?
		[ Description( "Alias for v:Nothing." ) ]
		object None = Nothing;
	}

	features Methods
	{
		[ Description( "The default value for t:Optional values is v:Nothing, i.e. to not "
					   "have a value." )
		  Returns( "v:Nothing" ) ]
		sealed method Default< Optional >() : Nothing
		{
			return Nothing;
		}

		[ Description( "Extract the actual value from an v:Optional value." ) ]
		abstract method Value< T : Object >( Optional< T > ) : T
			requires Optional != Nothing;
			
		method Value< Object >( Object ) : Object
		{
			return Object;
		}
		
		method Value< Object >( Nothing ) : Object
		{
			throw New< InvalidOperationException >( "Cannot get value of 'Nothing'!" );
		}
		
		[ Description( "Extract the value from an v:Optional value or, if it has none, return the given v:Default value." ) ]
		  Parameter( "Optional", "An optional value." )
		  Parameter( "Default", "Value to return if v:Optional is v:Nothing." )
		  Returns( "" ) ]
		method ValueOr< Object >( Optional< Object >, Default : Object ) : Object
		{
			if ( Optional == Nothing )
				return Default;
				
			return Value( Optional );
		}

		iterator method AllValues!< Object >( Enumerable< Optional< Object > > ) : Object
		{
			loop
			{
				local Element := Enumerable.Elements!;
				if ( Element != Nothing )
					return! Element.Value;
			}
		}
	}
}