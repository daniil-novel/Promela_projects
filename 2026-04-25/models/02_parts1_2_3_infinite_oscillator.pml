int sum = 0;
byte v = 0;

inline update_sum()
{
    if
    :: sum > 0 -> sum = sum - v
    :: else -> sum = sum + v
    fi;

    printf("v = %d, sum = %d\n", v, sum)
}

active proctype Oscillator()
{
    do
    :: v = 1; update_sum()
    :: v = 2; update_sum()
    :: v = 3; update_sum()
    od
}

ltl p1_zero_inf { [] <> (sum == 0) }

ltl p2_bounded { [] ((sum >= -3) && (sum <= 3)) }

ltl p3_strict_crossing {
    [] (((sum > 0) -> <> (sum < 0)) && ((sum < 0) -> <> (sum > 0)))
}

ltl p3_fixed_non_strict {
    [] (((sum > 0) -> <> (sum <= 0)) && ((sum < 0) -> <> (sum >= 0)))
}
