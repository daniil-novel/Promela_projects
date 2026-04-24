#define N 4

mtype = { CANDIDATE, LEADER };

chan ring[N] = [8] of { mtype, byte };

byte leaders_count = 0;
byte elected_id = 0;
bool elected = false;

proctype node(chan in, out; byte id)
{
    byte v;

    out ! CANDIDATE, id;

    do
    :: in ? CANDIDATE, v ->
        if
        :: v > id -> out ! CANDIDATE, v
        :: v < id -> skip
        :: v == id ->
            atomic {
                elected = true;
                elected_id = id;
                leaders_count++
            };
            out ! LEADER, id
        fi

    :: in ? LEADER, v ->
        if
        :: v != id -> out ! LEADER, v
        :: else -> skip
        fi;
        break
    od
}

init {
    byte i = 0;
    atomic {
        do
        :: i < N ->
            run node(ring[i], ring[(i + 1) % N], i);
            i++
        :: else -> break
        od
    }
}

ltl p1 { <> elected }
ltl p2 { [] (leaders_count <= 1) }
ltl p3 { [] (elected -> [] (elected && elected_id == N - 1)) }
