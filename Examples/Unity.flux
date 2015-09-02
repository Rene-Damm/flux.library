
module Unity::Persistence
{
	features Types
	{
	}
}

module Unity::EngineObject
{
	features Types
	{
		abstract type EngineObject;
	}

	features Fields
	{
		field InstanceID( EngineObject ) : 
	}
}

module Unity::GameObject
{
	features Types
	{
		type GameObject : EngineObject;
		abstract type GameObject::Component : EngineObject;
	}
}
