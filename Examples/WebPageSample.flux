
module WebPageSample
{
	features Methods
	{
		after LoadPage.Complete
		{
			Knockout.ApplyBindings;
		}
	}	
}
