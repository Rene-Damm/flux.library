
object CDDatabase;

type CDEntry;

field Title( CDEntry ) : String;
field Artist( CDEntry ) : String;
mutable field Rating( CDEntry ) : Unsigned< Integer >;
mutable field Ripped( CDEntry ) : Boolean;

field CDs( CDDatabase ) : mutable List< CDEntry >;

