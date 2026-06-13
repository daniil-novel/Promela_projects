#define K 11

byte arr[K];
byte pos;
byte i;
bool found;

active proctype search() {
    select(pos : 0 .. K-1);
    arr[pos] = 1;
    i = 0;
    found = false;

    do
    :: arr[i] == 1 ->
        found = true;
        break
    :: arr[i] == 0 ->
        if
        :: arr[pos] = 0; pos = (pos + 1) % K;       arr[pos] = 1
        :: arr[pos] = 0; pos = (pos - 1 + K) % K;   arr[pos] = 1
        :: skip
        fi;
        i = (i + 1) % K
    od
}

ltl termination { <> found }
