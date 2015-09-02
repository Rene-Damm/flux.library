
module System::Net::Http
{
	features Imports
	{
	}

	features Types
	{
		type HttpRequest;
		type HttpResponse;

		abstract type HttpStatusCode : Enumeration;
			object HttpStatusCode::Ok : HttpStatusCode;
	}

	features Methods
	{
		[ Description( "Returns the plain-text of the full HTTP response." ) ]
		method To< String >( HttpResponse ) : String
		{
		}

		[ Description( "Returns the plain-text of the full HTTP request." ) ]
		method To< String >( HttpRequest ) : String
		{
		}
	}
}