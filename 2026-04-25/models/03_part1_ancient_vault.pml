#define N 5
#define OFF 0
#define ON  1

mtype = { press };

chan panel[N] = [0] of { mtype };

bit pillar[N];
bool gate_open = false;
byte last_cmd = 255;

inline flip(i)
{
    if
    :: pillar[i] -> pillar[i] = OFF
    :: else -> pillar[i] = ON
    fi
}

inline update_gate()
{
    if
    :: pillar[0] && pillar[1] && pillar[2] && pillar[3] && pillar[4] ->
        gate_open = true
    :: else ->
        gate_open = false
    fi
}

inline execute_command(id)
{
    atomic {
        last_cmd = id;

        flip((id + 4) % N);
        flip(id);
        flip((id + 1) % N);

        update_gate();

        printf("command %d -> pillars [%d %d %d %d %d], gate_open = %d\n",
            id, pillar[0], pillar[1], pillar[2], pillar[3], pillar[4], gate_open)
    }
}

proctype ControlPillar(byte id)
{
    do
    :: gate_open -> break
    :: panel[id]?press -> execute_command(id)
    od
}

proctype Commander()
{
    do
    :: gate_open -> break
    :: !gate_open -> panel[0]!press
    :: !gate_open -> panel[1]!press
    :: !gate_open -> panel[2]!press
    :: !gate_open -> panel[3]!press
    :: !gate_open -> panel[4]!press
    od
}

init
{
    pillar[0] = OFF;
    pillar[1] = ON;
    pillar[2] = OFF;
    pillar[3] = ON;
    pillar[4] = ON;

    update_gate();

    run ControlPillar(0);
    run ControlPillar(1);
    run ControlPillar(2);
    run ControlPillar(3);
    run ControlPillar(4);
    run Commander()
}

ltl p1 { [] (!gate_open) }
