


module TextAdventure
{
	features Types
	{
		mutable object World;

		abstract type Location;
			object Location::LivingRoom : Location;
			object Location::Garden : Location;
			object Location::Attic : Location;

		abstract type Item;
			object Item::Bucket : Item;
			object Item::Whiskey : Item;
			object Item::Chain : Item;
			object Item::Frog : Item;

		type Passage;

		abstract type Direction : Enumeration;
			object Direction::West : Direction;
			object Direction::East : Direction;
			object Direction::South : Direction;
			object Direction::North : Direction;
			object Direction::Upstairs : Direction;
			object Direction::Downstairs : Direction;
	}

	features Fields
	{
		field Name( Location | Item | Passage ) : String;
		field Description( Location | Item ) : String;
		
		field Items( Location ) : mutable List< Item >;
		field Passages( Location ) : List< Passages >;

		field Direction( Passage ) : Direction;

		mutable field Location( Item ) : Location;

		mutable field CurrentLocation( World ) : Location;
		field Locations( World ) : Map< String, Location > =
		{
			local Map : New< HashTable< String, Location > >();

			Map[ "Living Room" ] = object : Location
			{
				  Name = "Living Room"
				, Description = "the living room.  A wizard is snoring loudly on the couch."
			};

			return Map;
		}
	}

	features Methods
	{
		method To< String >( Location::LivingRoom ) : String
		{
			return "the living room";
		}

		method To< String >( Location::Garden ) : String
		{
			return "a beautiful garden";
		}

		method To< String >( Location::Attic ) : String
		{
			return "the attic";
		}

		method Walk( Direction )
		{

		}

		method Look()
		{

		}
	}
}
