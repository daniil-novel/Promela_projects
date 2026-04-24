bool got_z = false;

chan ch = [26] of { byte };

active proctype Sender() {
    byte c = 'a';
    do
    :: c <= 'z' ->
        ch ! c;
        c++
    :: else -> break
    od
}

active proctype Receiver() {
    byte c;
    do
    :: ch ? c ->
        printf("%c\n", c);
        if
        :: c == 'z' ->
            got_z = true;
            break
        :: else -> skip
        fi
    od
}

ltl eventually_z { <> got_z }
