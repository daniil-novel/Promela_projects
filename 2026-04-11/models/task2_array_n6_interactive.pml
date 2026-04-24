/* Task 2
   N = 6
   Interactive version.

   To obtain Result = 1, one suitable choice is:
   a[0] = 1, a[1] = 0, a[2] = 0, a[3] = 0, a[4] = 0, a[5] = 0

   Then:
   1 + 0 + 0 - 0 - 0 - 0 = 1
*/

#define N 6

active proctype ARRAY() {
    int a[N];
    int i = 0;
    int sum = 0;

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

    printf("Array values:\n");
    i = 0;
    do
    :: i >= N ->
        break
    :: else ->
        printf("a[%d] = %d\n", i, a[i]);
        i++
    od;

    i = 0;
    do
    :: i >= N ->
        break
    :: else ->
        if
        :: (i % 2) == 0 ->
            sum = sum + a[i]
        :: else ->
            sum = sum - a[i]
        fi;
        i++
    od;

    printf("Result = %d\n", sum)
}
