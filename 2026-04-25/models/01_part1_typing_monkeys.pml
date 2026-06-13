#define TARGET_LEN 13

chan typed = [0] of { byte };

bool experiment_over = false;
bool matched = false;
byte matched_pos = 0;
byte last_char = 0;

inline update_match(c)
{
    if
    :: (matched_pos == 0 && c == 't') -> matched_pos = 1
    :: (matched_pos == 1 && c == 'o') -> matched_pos = 2
    :: (matched_pos == 2 && c == 'b') -> matched_pos = 3
    :: (matched_pos == 3 && c == 'e') -> matched_pos = 4
    :: (matched_pos == 4 && c == 'o') -> matched_pos = 5
    :: (matched_pos == 5 && c == 'r') -> matched_pos = 6
    :: (matched_pos == 6 && c == 'n') -> matched_pos = 7
    :: (matched_pos == 7 && c == 'o') -> matched_pos = 8
    :: (matched_pos == 8 && c == 't') -> matched_pos = 9
    :: (matched_pos == 9 && c == 't') -> matched_pos = 10
    :: (matched_pos == 9 && c == 'o') -> matched_pos = 2
    :: (matched_pos == 10 && c == 'o') -> matched_pos = 11
    :: (matched_pos == 11 && c == 'b') -> matched_pos = 12
    :: (matched_pos == 12 && c == 'e') -> matched_pos = TARGET_LEN
    :: else ->
        if
        :: c == 't' -> matched_pos = 1
        :: else -> matched_pos = 0
        fi
    fi;

    printf("received '%c', position = %d/%d\n", c, matched_pos, TARGET_LEN);

    if
    :: matched_pos == TARGET_LEN ->
        printf("MATCH: tobeornottobe\n");
        matched = true;
        experiment_over = true
    :: else -> skip
    fi
}

proctype Monkey(byte letter)
{
    do
    :: experiment_over -> break
    :: !experiment_over -> typed!letter
    od
}

proctype Reviewer()
{
    do
    :: experiment_over -> break
    :: typed?last_char -> update_match(last_char)
    od
}

init
{
    run Reviewer();

    run Monkey('a');
    run Monkey('b');
    run Monkey('c');
    run Monkey('d');
    run Monkey('e');
    run Monkey('f');
    run Monkey('g');
    run Monkey('h');
    run Monkey('i');
    run Monkey('j');
    run Monkey('k');
    run Monkey('l');
    run Monkey('m');
    run Monkey('n');
    run Monkey('o');
    run Monkey('p');
    run Monkey('q');
    run Monkey('r');
    run Monkey('s');
    run Monkey('t');
    run Monkey('u');
    run Monkey('v');
    run Monkey('w');
    run Monkey('x');
    run Monkey('y');
    run Monkey('z')
}

ltl p1 { [] (!matched) }
