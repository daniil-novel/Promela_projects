#define N   5
#define TOP 4

byte floor;
bool door[N];
bool called[N];

inline step() {
    if
    :: up && floor < TOP  -> floor++
    :: up && floor == TOP -> up = false
    :: !up && floor > 0   -> floor--
    :: !up && floor == 0  -> up = true
    fi
}

active proctype buttons() {
    do
    :: called[0] = true
    :: called[1] = true
    :: called[2] = true
    :: called[3] = true
    :: called[4] = true
    od
}

active proctype elevator() {
    bool up = true;

    do
    :: called[TOP] && floor < TOP -> floor++

    :: atomic {
           called[TOP] && floor == TOP ->
           door[TOP]  = true;
           called[TOP] = false;
           door[TOP]  = false
       };
       up = false

    :: atomic {
           !called[TOP] && called[floor] ->
           door[floor]   = true;
           called[floor] = false;
           door[floor]   = false
       };
       step()

    :: !called[TOP] && !called[floor] -> step()
    od
}

ltl safety_door {
    [] (
        (door[0] -> floor == 0) &&
        (door[1] -> floor == 1) &&
        (door[2] -> floor == 2) &&
        (door[3] -> floor == 3) &&
        (door[4] -> floor == 4)
    )
}

ltl service_eventually {
    (<> [] !called[TOP]) ->
    [] (
        (called[0] -> <> !called[0]) &&
        (called[1] -> <> !called[1]) &&
        (called[2] -> <> !called[2]) &&
        (called[3] -> <> !called[3]) &&
        (called[4] -> <> !called[4])
    )
}

ltl back_to_zero {
    (<> [] !called[TOP]) -> ([] <> (floor == 0))
}

ltl express_top {
    [] !(called[TOP] && (door[0] || door[1] || door[2] || door[3]))
}
