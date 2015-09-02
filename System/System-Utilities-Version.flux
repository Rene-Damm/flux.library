[ Description( "Utility types and functions dealing with versioning." ) ]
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

////REVIEW: move to System.Utilities/
module System::Utilities::Version
{
	features Types
	{
		[ Description( "An object that identifies a particular version." ) ]
		abstract immutable type Version;

			type VersionNumber : Version & Traits::Ordered< VersionNumber >;

			type VersionString : Version;

		abstract type Traits::Versioned< Traits::Ordered >;
	}

	features Fields
	{
		field Major( VersionNumber ) : Integer;
		
		field Minor( VersionNumber ) : Optional< Integer >;
		
		field Revision( VersionNumber ) : Optional< Integer >;
		
		field Build( VersionNumber ) : Optional< Integer >;

		field Tag( VersionNumber ) : Optional< String >;
		
		field Version< T : Ordered >( Versioned< T > ) : T;	
	}

	features Methods
	{
		features Conversions
		{
			method To< Integer[ 3 ] >( Version ) : Integer[ 3 ]
			{
				return ( Version.Major, Version.Minor.ValueOr( 0 ), Version.Revision.ValueOr( 0 ) );
			}
			
			[ Description( "Convert the given v:Version number to a quadruple of integers." ) ]
			[ Example( "local Version := New< Version >( 2, 1, 0, 345 );\n"
					   "Version.To< Integer[ 4 ] >; // Gives ( 2, 1, 0, 345 )" ) ]
			method To< Integer[ 4 ] >( Version ) : Integer[ 4 ]
			{
				return ( Version.Major, Version.Minor.ValueOr( 0 ), Version.Revision.ValueOr( 0 ), Version.Build.ValueOr( 0 ) );
			}
		}	
	}
}