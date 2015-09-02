
type Branch;
type Method;
type Class;
type Function;
type Repository;
type Changeset;

abstract type Change;
    type Change::Add : Change;
    type Change::Remove : Change;
    type Change::Modify : Change;
        type Change::Shorten : Change::Modify;
        type Change::Enlarge : Change::Modify;
        type Change::Comment : Chnage::Modify;
        type Change::Format : Change::Modify;
