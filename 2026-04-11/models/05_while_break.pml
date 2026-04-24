/* while (1) { if (a < b) break; else a++; } */

init {
    int a = 1;
    int b = 2;

    do
    :: a < b ->
        break
    :: else ->
        a++
    od;

    printf("a = %d\n", a)
}
