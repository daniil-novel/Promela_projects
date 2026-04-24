/* Task 2, Part 1
*/

#define N 10

active proctype ARRAY() {
    int a[N];
    int i = 0;

    do
    :: i >= N ->
        break
    :: else ->
        if
        :: a[i] = 0
        :: a[i] = 1
        :: a[i] = 2
        :: a[i] = 3
        :: a[i] = 4
        :: a[i] = 5
        fi;
        i++
    od;

    printf("Array after non-deterministic initialization:\n");
    i = 0;
    do
    :: i >= N ->
        break
    :: else ->
        printf("a[%d] = %d\n", i, a[i]);
        i++
    od
}
