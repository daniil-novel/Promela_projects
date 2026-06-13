
#define RED   false
#define GREEN true

bool B_SENSE, R_SENSE, BK_SENSE, G_SENSE, P_SENSE, PED_SENSE;

bool B_LIGHT, R_LIGHT, BK_LIGHT, G_LIGHT, P_LIGHT, PED_LIGHT;

chan res0 = [1] of { bit };   /* B x BK  */
chan res1 = [1] of { bit };   /* B  x G   */
chan res2 = [1] of { bit };   /* B  x PED */
chan res3 = [1] of { bit };   /* R  x BK  */
chan res4 = [1] of { bit };   /* R  x P   */
chan res5 = [1] of { bit };   /* R  x PED */
chan res6 = [1] of { bit };   /* G  x P   */

active proctype ENV_B() {
  do
  :: !B_SENSE && B_LIGHT == RED    -> B_SENSE = true
  ::  B_SENSE && B_LIGHT == GREEN  -> B_SENSE = false
  od
}
active proctype ENV_R() {
  do
  :: !R_SENSE && R_LIGHT == RED    -> R_SENSE = true
  ::  R_SENSE && R_LIGHT == GREEN  -> R_SENSE = false
  od
}
active proctype ENV_BK() {
  do
  :: !BK_SENSE && BK_LIGHT == RED   -> BK_SENSE = true
  ::  BK_SENSE && BK_LIGHT == GREEN -> BK_SENSE = false
  od
}
active proctype ENV_G() {
  do
  :: !G_SENSE && G_LIGHT == RED    -> G_SENSE = true
  ::  G_SENSE && G_LIGHT == GREEN  -> G_SENSE = false
  od
}
active proctype ENV_P() {
  do
  :: !P_SENSE && P_LIGHT == RED    -> P_SENSE = true
  ::  P_SENSE && P_LIGHT == GREEN  -> P_SENSE = false
  od
}
active proctype ENV_PED() {
  do
  :: !PED_SENSE && PED_LIGHT == RED   -> PED_SENSE = true
  ::  PED_SENSE && PED_LIGHT == GREEN -> PED_SENSE = false
  od
}

active proctype CTRL_B() {        /* needs res0, res1, res2 */
  do
  :: B_SENSE ->
       res0 ! 1;  res1 ! 1;  res2 ! 1;     /* (1)+(2) wait & occupy */
       B_LIGHT = GREEN;                    /* (3) work              */
       (!B_SENSE);                         /*     queue served      */
       B_LIGHT = RED;
       res0 ? 1;  res1 ? 1;  res2 ? 1      /* (4) free              */
  od
}
active proctype CTRL_R() {        /* needs res3, res4, res5 */
  do
  :: R_SENSE ->
       res3 ! 1;  res4 ! 1;  res5 ! 1;
       R_LIGHT = GREEN;
       (!R_SENSE);
       R_LIGHT = RED;
       res3 ? 1;  res4 ? 1;  res5 ? 1
  od
}
active proctype CTRL_BK() {       /* needs res0, res3 */
  do
  :: BK_SENSE ->
       res0 ! 1;  res3 ! 1;
       BK_LIGHT = GREEN;
       (!BK_SENSE);
       BK_LIGHT = RED;
       res0 ? 1;  res3 ? 1
  od
}
active proctype CTRL_G() {        /* needs res1, res6 */
  do
  :: G_SENSE ->
       res1 ! 1;  res6 ! 1;
       G_LIGHT = GREEN;
       (!G_SENSE);
       G_LIGHT = RED;
       res1 ? 1;  res6 ? 1
  od
}
active proctype CTRL_P() {        /* needs res4, res6 */
  do
  :: P_SENSE ->
       res4 ! 1;  res6 ! 1;
       P_LIGHT = GREEN;
       (!P_SENSE);
       P_LIGHT = RED;
       res4 ? 1;  res6 ? 1
  od
}
active proctype CTRL_PED() {      /* needs res2, res5 */
  do
  :: PED_SENSE ->
       res2 ! 1;  res5 ! 1;
       PED_LIGHT = GREEN;
       (!PED_SENSE);
       PED_LIGHT = RED;
       res2 ? 1;  res5 ? 1
  od
}


/* SAFETY: no two conflicting lights are green at the same time. */
ltl safety {
  [] !(
    (B_LIGHT==GREEN && BK_LIGHT==GREEN)  ||
    (B_LIGHT==GREEN && G_LIGHT==GREEN)   ||
    (B_LIGHT==GREEN && PED_LIGHT==GREEN) ||
    (R_LIGHT==GREEN && BK_LIGHT==GREEN)  ||
    (R_LIGHT==GREEN && P_LIGHT==GREEN)   ||
    (R_LIGHT==GREEN && PED_LIGHT==GREEN) ||
    (G_LIGHT==GREEN && P_LIGHT==GREEN)
  )
}

/* LIVENESS: a waiting queue at a red light is eventually served. */
ltl live_B   { [] ((B_SENSE   && B_LIGHT==RED)   -> <> (B_LIGHT==GREEN))   }
ltl live_R   { [] ((R_SENSE   && R_LIGHT==RED)   -> <> (R_LIGHT==GREEN))   }
ltl live_BK  { [] ((BK_SENSE  && BK_LIGHT==RED)  -> <> (BK_LIGHT==GREEN))  }
ltl live_G   { [] ((G_SENSE   && G_LIGHT==RED)   -> <> (G_LIGHT==GREEN))   }
ltl live_P   { [] ((P_SENSE   && P_LIGHT==RED)   -> <> (P_LIGHT==GREEN))   }
ltl live_PED { [] ((PED_SENSE && PED_LIGHT==RED) -> <> (PED_LIGHT==GREEN)) }

/* FAIRNESS: no lane monopolises the crossroads — every light is red
 * infinitely often ... */
ltl fair_B   { []<> (B_LIGHT==RED)   }
ltl fair_R   { []<> (R_LIGHT==RED)   }
ltl fair_BK  { []<> (BK_LIGHT==RED)  }
ltl fair_G   { []<> (G_LIGHT==RED)   }
ltl fair_P   { []<> (P_LIGHT==RED)   }
ltl fair_PED { []<> (PED_LIGHT==RED) }

/* ... and, conversely, every direction is served infinitely often. */
ltl serve_B   { []<> (B_LIGHT==GREEN)   }
ltl serve_R   { []<> (R_LIGHT==GREEN)   }
ltl serve_BK  { []<> (BK_LIGHT==GREEN)  }
ltl serve_G   { []<> (G_LIGHT==GREEN)   }
ltl serve_P   { []<> (P_LIGHT==GREEN)   }
ltl serve_PED { []<> (PED_LIGHT==GREEN) }
