/* a = (b > c) ? b : c */

init {
    int a;
    int b = 2;
    int c = 3;

    if
    :: b > c ->
        a = b
    :: else ->
        a = c
    fi;

    printf("a = %d\n", a)
}
