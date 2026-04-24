/* if (a < b) { printf("good"); } else { printf("bad"); } */

init {
    int a = 1;
    int b = 2;

    if
    :: a < b -> printf("good\n")
    :: else -> printf("bad\n")
    fi
}
