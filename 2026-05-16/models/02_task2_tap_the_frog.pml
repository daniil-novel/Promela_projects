#define N 7
#define EMPTY 0
#define GREEN 1
#define PURPLE 2

byte pad[N];
byte moves;

init {
    pad[0] = GREEN;  pad[1] = GREEN;  pad[2] = GREEN;
    pad[3] = EMPTY;
    pad[4] = PURPLE; pad[5] = PURPLE; pad[6] = PURPLE;
    moves = 0;

    run frog(0, GREEN);
    run frog(1, GREEN);
    run frog(2, GREEN);
    run frog(4, PURPLE);
    run frog(5, PURPLE);
    run frog(6, PURPLE);
}

proctype frog(byte start_pos; byte color) {
    byte p;
    p = start_pos;

    /* Каждый прыжок — один переход модели (d_step).
       Это резко уменьшает глубину BFS и пространство состояний,
       а значение moves сразу равно длине найденного пути. */
    do
    :: d_step {
           p + 1 < N && pad[p+1] == EMPTY ->
           pad[p+1] = color; pad[p] = EMPTY; p = p + 1; moves++
       }
    :: d_step {
           p >= 1 && pad[p-1] == EMPTY ->
           pad[p-1] = color; pad[p] = EMPTY; p = p - 1; moves++
       }
    :: d_step {
           p + 2 < N && pad[p+1] != EMPTY && pad[p+2] == EMPTY ->
           pad[p+2] = color; pad[p] = EMPTY; p = p + 2; moves++
       }
    :: d_step {
           p >= 2 && pad[p-1] != EMPTY && pad[p-2] == EMPTY ->
           pad[p-2] = color; pad[p] = EMPTY; p = p - 2; moves++
       }
    :: color == GREEN  && p >= 4 -> break
    :: color == PURPLE && p <= 2 -> break
    od
}

ltl goal_neg {
    [] !(pad[0] == PURPLE && pad[1] == PURPLE && pad[2] == PURPLE &&
         pad[4] == GREEN  && pad[5] == GREEN  && pad[6] == GREEN)
}
