/* for (int i = 0; i < 100; i++) { printf("i = %d", i); } */

init {
    byte i = 0;

    do
    :: i < 100 ->
        printf("i = %d\n", i);
        i++
    :: else ->
        break
    od
}
