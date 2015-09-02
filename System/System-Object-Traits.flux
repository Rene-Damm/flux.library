[ Description( "A set of abstract object traits which characterize common object behaviors." )
  Copyright( "Copyright (C) 2014-2015 Rene Damm"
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

module System::Object::Traits
{
	features Types
	{
		abstract type Trait;

			[ Description( "An object that has an identity that is unique from its peers." ) ]
			abstract type Traits::Unique< Key : Object = Integer > : Trait;
			
				[ Description( "An object that is unique within the context of a specific object." ) ]
				abstract type Traits::LocallyUnique< Key : Object = Integer, Context : Object > : Traits::Unique< Key >;
				
				[ Description( "An object that has a strictly unique identity regardless of context." ) ]
				abstract type Traits::GloballyUnique< Key : Guid > : Traits::Unique< Key >;
			
			abstract type Traits::Hashed< Hash = CryptographicHash > : Trait;

				abstract type Traits::Hashable< Hash = CryptographicHash > : Traits::Hashed< Hash >;

			[ Description( "An object that has a name." ) ]
			abstract type Traits::Named : Trait;

				[ Description( "An object that can be given a name." ) ]
				abstract type Traits::Nameable : Traits::Named;

			[ Description( "An object which is owned by another object." ) ]
			abstract type Traits::Owned< Owner : Object > : Trait;

				[ Description( "An object which can be assigned to be owned by another object." ) ]
				abstract type Traits::Ownable< Owner : Object > : Traits::Owned< Owner >;

			[ Description( "An object which is hosted inside another object." ) ]
			abstract type Traits::Hosted< Host : Object > : Trait;

				[ Description( "An object which can be assigned to be hosted inside another object." ) ]
				abstract type Traits::Hostable< Host : Object > : Traits::Hosted< Host >;

			[ Description( "An object which is contained inside another object." ) ]
			abstract type Traits::Contained< Container : Object > : Trait;

				abstract type Traits::Containable< Container : Object > : Trait;

			[ Description( "An object that is a child of another object." ) ]
			abstract type Traits::Child< Parent : Object > : Trait;

				[ Description( "An object that can be made to be a child of another object." ) ]
				abstract type Traits::Childable< Parent : Object > : Trait;

			[ Description( "An object " ) ]
			abstract type Traits::Parent< Children : Object > : Trait;

				////REVIEW: this is a misleading name; would suggest that it is a child with can be parented to another object
				abstract type Traits::Parentable< Children : Object > : Traits::Parent< Children >;

			[ Description( "A mutable object that can be frozen for further modifications making it quasi-immutable." ) ]
			abstract type Traits::Freezable : Trait;

			[ Description( "A mutable object that encapsulates an update process." ) ]
			abstract type Traits::Updatable : Trait;

			[ Description( "A mutable object that signals whether it requires an update." ) ]
			abstract type Traits::Dirtyable : Trait;
	}

	features Fields
	{
		[ Description( "Value that uniquely identifies the object among its peers." ) ]
		field Id< Key : Object >( Traits::Unique< Key > ) : Key;
		
		[ Description( "Object with respect to which the object is unique." ) ]
		field Context( Traits::LocallyUnique ) : Object;

		field Context( Traits::GloballyUnique ) = Global;

		[ Description( "Name of the object." ) ]
		field Name( Traits::Named ) : String;
		
		[ Description( "Other object that owns the object." ) ]
		field Owner< Owner : Object >( Traits::Owned< Owner > ) : Owner;

		////REVIEW: problem is that the type probably needs to change to an Optional type, too (could also be left for user to decide, though)
		[ Description( "Current owner of the object." ) ]
		mutable field Owner< Owner : Object >( Traits::Ownable< Owner > ) : Owner;

		field Parent< Parent : Object >( Traits::Child< Parent > ) : Parent;

		mutable field IsFrozen( Traits::Freezable ) : Boolean;

		field IsDirty( Traits::Dirtyable ) : Boolean;
	}

	features Methods
	{
		abstract method Update( mutable Traits::Updatable );

		abstract method Update( mutable Traits::Dirtyable )////REVIEW: too specific; an object having a dirty state does not generally imply it can be updated by simply calling a method on the object
			postcondition !Dirtyable.IsDirty;
	}
}
