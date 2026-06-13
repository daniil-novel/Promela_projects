#define rand	pan_rand
#define pthread_equal(a,b)	((a)==(b))
#if defined(HAS_CODE) && defined(VERBOSE)
	#ifdef BFS_PAR
		bfs_printf("Pr: %d Tr: %d\n", II, t->forw);
	#else
		cpu_printf("Pr: %d Tr: %d\n", II, t->forw);
	#endif
#endif
	switch (t->forw) {
	default: Uerror("bad forward move");
	case 0:	/* if without executable clauses */
		continue;
	case 1: /* generic 'goto' or 'skip' */
		IfNotBlocked
		_m = 3; goto P999;
	case 2: /* generic 'else' */
		IfNotBlocked
		if (trpt->o_pm&1) continue;
		_m = 3; goto P999;

		 /* CLAIM p1 */
	case 3: // STATE 1 - _spin_nvr.tmp:3 - [(!(!(matched)))] (6:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][1] = 1;
		if (!( !( !(((int)now.matched)))))
			continue;
		/* merge: assert(!(!(!(matched))))(0, 2, 6) */
		reached[3][2] = 1;
		spin_assert( !( !( !(((int)now.matched)))), " !( !( !(matched)))", II, tt, t);
		/* merge: .(goto)(0, 7, 6) */
		reached[3][7] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 4: // STATE 10 - _spin_nvr.tmp:8 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][10] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 5: // STATE 1 - ..\\..\\models\\01_part1_typing_monkeys.pml:63 - [(run Reviewer())] (0:0:0 - 1)
		IfNotBlocked
		reached[2][1] = 1;
		if (!(addproc(II, 1, 1, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 2 - ..\\..\\models\\01_part1_typing_monkeys.pml:65 - [(run Monkey(97))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][2] = 1;
		if (!(addproc(II, 1, 0, 97)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 3 - ..\\..\\models\\01_part1_typing_monkeys.pml:66 - [(run Monkey(98))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 0, 98)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 4 - ..\\..\\models\\01_part1_typing_monkeys.pml:67 - [(run Monkey(99))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][4] = 1;
		if (!(addproc(II, 1, 0, 99)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 9: // STATE 5 - ..\\..\\models\\01_part1_typing_monkeys.pml:68 - [(run Monkey(100))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][5] = 1;
		if (!(addproc(II, 1, 0, 100)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 6 - ..\\..\\models\\01_part1_typing_monkeys.pml:69 - [(run Monkey(101))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][6] = 1;
		if (!(addproc(II, 1, 0, 101)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 7 - ..\\..\\models\\01_part1_typing_monkeys.pml:70 - [(run Monkey(102))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][7] = 1;
		if (!(addproc(II, 1, 0, 102)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 8 - ..\\..\\models\\01_part1_typing_monkeys.pml:71 - [(run Monkey(103))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][8] = 1;
		if (!(addproc(II, 1, 0, 103)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 13: // STATE 9 - ..\\..\\models\\01_part1_typing_monkeys.pml:72 - [(run Monkey(104))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][9] = 1;
		if (!(addproc(II, 1, 0, 104)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 10 - ..\\..\\models\\01_part1_typing_monkeys.pml:73 - [(run Monkey(105))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][10] = 1;
		if (!(addproc(II, 1, 0, 105)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 11 - ..\\..\\models\\01_part1_typing_monkeys.pml:74 - [(run Monkey(106))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][11] = 1;
		if (!(addproc(II, 1, 0, 106)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 16: // STATE 12 - ..\\..\\models\\01_part1_typing_monkeys.pml:75 - [(run Monkey(107))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][12] = 1;
		if (!(addproc(II, 1, 0, 107)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 13 - ..\\..\\models\\01_part1_typing_monkeys.pml:76 - [(run Monkey(108))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][13] = 1;
		if (!(addproc(II, 1, 0, 108)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 14 - ..\\..\\models\\01_part1_typing_monkeys.pml:77 - [(run Monkey(109))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][14] = 1;
		if (!(addproc(II, 1, 0, 109)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 19: // STATE 15 - ..\\..\\models\\01_part1_typing_monkeys.pml:78 - [(run Monkey(110))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][15] = 1;
		if (!(addproc(II, 1, 0, 110)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 16 - ..\\..\\models\\01_part1_typing_monkeys.pml:79 - [(run Monkey(111))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][16] = 1;
		if (!(addproc(II, 1, 0, 111)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 21: // STATE 17 - ..\\..\\models\\01_part1_typing_monkeys.pml:80 - [(run Monkey(112))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][17] = 1;
		if (!(addproc(II, 1, 0, 112)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 22: // STATE 18 - ..\\..\\models\\01_part1_typing_monkeys.pml:81 - [(run Monkey(113))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][18] = 1;
		if (!(addproc(II, 1, 0, 113)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 23: // STATE 19 - ..\\..\\models\\01_part1_typing_monkeys.pml:82 - [(run Monkey(114))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][19] = 1;
		if (!(addproc(II, 1, 0, 114)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 24: // STATE 20 - ..\\..\\models\\01_part1_typing_monkeys.pml:83 - [(run Monkey(115))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][20] = 1;
		if (!(addproc(II, 1, 0, 115)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 25: // STATE 21 - ..\\..\\models\\01_part1_typing_monkeys.pml:84 - [(run Monkey(116))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][21] = 1;
		if (!(addproc(II, 1, 0, 116)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 26: // STATE 22 - ..\\..\\models\\01_part1_typing_monkeys.pml:85 - [(run Monkey(117))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][22] = 1;
		if (!(addproc(II, 1, 0, 117)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 27: // STATE 23 - ..\\..\\models\\01_part1_typing_monkeys.pml:86 - [(run Monkey(118))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][23] = 1;
		if (!(addproc(II, 1, 0, 118)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 28: // STATE 24 - ..\\..\\models\\01_part1_typing_monkeys.pml:87 - [(run Monkey(119))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][24] = 1;
		if (!(addproc(II, 1, 0, 119)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 29: // STATE 25 - ..\\..\\models\\01_part1_typing_monkeys.pml:88 - [(run Monkey(120))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][25] = 1;
		if (!(addproc(II, 1, 0, 120)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 30: // STATE 26 - ..\\..\\models\\01_part1_typing_monkeys.pml:89 - [(run Monkey(121))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][26] = 1;
		if (!(addproc(II, 1, 0, 121)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 31: // STATE 27 - ..\\..\\models\\01_part1_typing_monkeys.pml:90 - [(run Monkey(122))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][27] = 1;
		if (!(addproc(II, 1, 0, 122)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 32: // STATE 28 - ..\\..\\models\\01_part1_typing_monkeys.pml:91 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][28] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Reviewer */
	case 33: // STATE 1 - ..\\..\\models\\01_part1_typing_monkeys.pml:56 - [(experiment_over)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][1] = 1;
		if (!(((int)now.experiment_over)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 34: // STATE 3 - ..\\..\\models\\01_part1_typing_monkeys.pml:57 - [typed?last_char] (0:0:1 - 1)
		reached[1][3] = 1;
		if (boq != now.typed) continue;
		if (q_len(now.typed) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((int)now.last_char);
		;
		now.last_char = qrecv(now.typed, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("last_char", ((int)now.last_char));
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.typed);
			sprintf(simtmp, "%d", ((int)now.last_char)); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.typed))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 35: // STATE 4 - ..\\..\\models\\01_part1_typing_monkeys.pml:13 - [(((matched_pos==0)&&(last_char==116)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][4] = 1;
		if (!(((((int)now.matched_pos)==0)&&(((int)now.last_char)==116))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 36: // STATE 5 - ..\\..\\models\\01_part1_typing_monkeys.pml:13 - [matched_pos = 1] (0:0:1 - 1)
		IfNotBlocked
		reached[1][5] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 1;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 37: // STATE 6 - ..\\..\\models\\01_part1_typing_monkeys.pml:14 - [(((matched_pos==1)&&(last_char==111)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][6] = 1;
		if (!(((((int)now.matched_pos)==1)&&(((int)now.last_char)==111))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 7 - ..\\..\\models\\01_part1_typing_monkeys.pml:14 - [matched_pos = 2] (0:0:1 - 1)
		IfNotBlocked
		reached[1][7] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 2;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 39: // STATE 8 - ..\\..\\models\\01_part1_typing_monkeys.pml:15 - [(((matched_pos==2)&&(last_char==98)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][8] = 1;
		if (!(((((int)now.matched_pos)==2)&&(((int)now.last_char)==98))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 40: // STATE 9 - ..\\..\\models\\01_part1_typing_monkeys.pml:15 - [matched_pos = 3] (0:0:1 - 1)
		IfNotBlocked
		reached[1][9] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 3;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 41: // STATE 10 - ..\\..\\models\\01_part1_typing_monkeys.pml:16 - [(((matched_pos==3)&&(last_char==101)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][10] = 1;
		if (!(((((int)now.matched_pos)==3)&&(((int)now.last_char)==101))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 42: // STATE 11 - ..\\..\\models\\01_part1_typing_monkeys.pml:16 - [matched_pos = 4] (0:0:1 - 1)
		IfNotBlocked
		reached[1][11] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 4;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 43: // STATE 12 - ..\\..\\models\\01_part1_typing_monkeys.pml:17 - [(((matched_pos==4)&&(last_char==111)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][12] = 1;
		if (!(((((int)now.matched_pos)==4)&&(((int)now.last_char)==111))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 44: // STATE 13 - ..\\..\\models\\01_part1_typing_monkeys.pml:17 - [matched_pos = 5] (0:0:1 - 1)
		IfNotBlocked
		reached[1][13] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 5;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 45: // STATE 14 - ..\\..\\models\\01_part1_typing_monkeys.pml:18 - [(((matched_pos==5)&&(last_char==114)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][14] = 1;
		if (!(((((int)now.matched_pos)==5)&&(((int)now.last_char)==114))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 46: // STATE 15 - ..\\..\\models\\01_part1_typing_monkeys.pml:18 - [matched_pos = 6] (0:0:1 - 1)
		IfNotBlocked
		reached[1][15] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 6;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 47: // STATE 16 - ..\\..\\models\\01_part1_typing_monkeys.pml:19 - [(((matched_pos==6)&&(last_char==110)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][16] = 1;
		if (!(((((int)now.matched_pos)==6)&&(((int)now.last_char)==110))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 48: // STATE 17 - ..\\..\\models\\01_part1_typing_monkeys.pml:19 - [matched_pos = 7] (0:0:1 - 1)
		IfNotBlocked
		reached[1][17] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 7;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 49: // STATE 18 - ..\\..\\models\\01_part1_typing_monkeys.pml:20 - [(((matched_pos==7)&&(last_char==111)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][18] = 1;
		if (!(((((int)now.matched_pos)==7)&&(((int)now.last_char)==111))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 50: // STATE 19 - ..\\..\\models\\01_part1_typing_monkeys.pml:20 - [matched_pos = 8] (0:0:1 - 1)
		IfNotBlocked
		reached[1][19] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 8;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 51: // STATE 20 - ..\\..\\models\\01_part1_typing_monkeys.pml:21 - [(((matched_pos==8)&&(last_char==116)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][20] = 1;
		if (!(((((int)now.matched_pos)==8)&&(((int)now.last_char)==116))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 52: // STATE 21 - ..\\..\\models\\01_part1_typing_monkeys.pml:21 - [matched_pos = 9] (0:0:1 - 1)
		IfNotBlocked
		reached[1][21] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 9;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 53: // STATE 22 - ..\\..\\models\\01_part1_typing_monkeys.pml:22 - [(((matched_pos==9)&&(last_char==116)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][22] = 1;
		if (!(((((int)now.matched_pos)==9)&&(((int)now.last_char)==116))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 54: // STATE 23 - ..\\..\\models\\01_part1_typing_monkeys.pml:22 - [matched_pos = 10] (0:0:1 - 1)
		IfNotBlocked
		reached[1][23] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 10;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 55: // STATE 24 - ..\\..\\models\\01_part1_typing_monkeys.pml:23 - [(((matched_pos==9)&&(last_char==111)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][24] = 1;
		if (!(((((int)now.matched_pos)==9)&&(((int)now.last_char)==111))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 56: // STATE 25 - ..\\..\\models\\01_part1_typing_monkeys.pml:23 - [matched_pos = 2] (0:0:1 - 1)
		IfNotBlocked
		reached[1][25] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 2;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 57: // STATE 26 - ..\\..\\models\\01_part1_typing_monkeys.pml:24 - [(((matched_pos==10)&&(last_char==111)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][26] = 1;
		if (!(((((int)now.matched_pos)==10)&&(((int)now.last_char)==111))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 58: // STATE 27 - ..\\..\\models\\01_part1_typing_monkeys.pml:24 - [matched_pos = 11] (0:0:1 - 1)
		IfNotBlocked
		reached[1][27] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 11;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 59: // STATE 28 - ..\\..\\models\\01_part1_typing_monkeys.pml:25 - [(((matched_pos==11)&&(last_char==98)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][28] = 1;
		if (!(((((int)now.matched_pos)==11)&&(((int)now.last_char)==98))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 60: // STATE 29 - ..\\..\\models\\01_part1_typing_monkeys.pml:25 - [matched_pos = 12] (0:0:1 - 1)
		IfNotBlocked
		reached[1][29] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 12;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 61: // STATE 30 - ..\\..\\models\\01_part1_typing_monkeys.pml:26 - [(((matched_pos==12)&&(last_char==101)))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][30] = 1;
		if (!(((((int)now.matched_pos)==12)&&(((int)now.last_char)==101))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 62: // STATE 31 - ..\\..\\models\\01_part1_typing_monkeys.pml:26 - [matched_pos = 13] (0:0:1 - 1)
		IfNotBlocked
		reached[1][31] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 13;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 63: // STATE 33 - ..\\..\\models\\01_part1_typing_monkeys.pml:29 - [((last_char==116))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][33] = 1;
		if (!((((int)now.last_char)==116)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 64: // STATE 34 - ..\\..\\models\\01_part1_typing_monkeys.pml:29 - [matched_pos = 1] (0:0:1 - 1)
		IfNotBlocked
		reached[1][34] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 1;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 65: // STATE 36 - ..\\..\\models\\01_part1_typing_monkeys.pml:30 - [matched_pos = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[1][36] = 1;
		(trpt+1)->bup.oval = ((int)now.matched_pos);
		now.matched_pos = 0;
#ifdef VAR_RANGES
		logval("matched_pos", ((int)now.matched_pos));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 66: // STATE 41 - ..\\..\\models\\01_part1_typing_monkeys.pml:34 - [printf('received '%c', position = %d/%d\\n',last_char,matched_pos,13)] (0:0:0 - 18)
		IfNotBlocked
		reached[1][41] = 1;
		Printf("received '%c', position = %d/%d\n", ((int)now.last_char), ((int)now.matched_pos), 13);
		_m = 3; goto P999; /* 0 */
	case 67: // STATE 42 - ..\\..\\models\\01_part1_typing_monkeys.pml:37 - [((matched_pos==13))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][42] = 1;
		if (!((((int)now.matched_pos)==13)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 68: // STATE 43 - ..\\..\\models\\01_part1_typing_monkeys.pml:38 - [printf('MATCH: tobeornottobe\\n')] (0:0:0 - 1)
		IfNotBlocked
		reached[1][43] = 1;
		Printf("MATCH: tobeornottobe\n");
		_m = 3; goto P999; /* 0 */
	case 69: // STATE 44 - ..\\..\\models\\01_part1_typing_monkeys.pml:39 - [matched = 1] (0:0:1 - 1)
		IfNotBlocked
		reached[1][44] = 1;
		(trpt+1)->bup.oval = ((int)now.matched);
		now.matched = 1;
#ifdef VAR_RANGES
		logval("matched", ((int)now.matched));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 70: // STATE 45 - ..\\..\\models\\01_part1_typing_monkeys.pml:40 - [experiment_over = 1] (0:0:1 - 1)
		IfNotBlocked
		reached[1][45] = 1;
		(trpt+1)->bup.oval = ((int)now.experiment_over);
		now.experiment_over = 1;
#ifdef VAR_RANGES
		logval("experiment_over", ((int)now.experiment_over));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 71: // STATE 54 - ..\\..\\models\\01_part1_typing_monkeys.pml:59 - [-end-] (0:0:0 - 3)
		IfNotBlocked
		reached[1][54] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Monkey */
	case 72: // STATE 1 - ..\\..\\models\\01_part1_typing_monkeys.pml:48 - [(experiment_over)] (0:0:0 - 1)
		IfNotBlocked
		reached[0][1] = 1;
		if (!(((int)now.experiment_over)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 73: // STATE 3 - ..\\..\\models\\01_part1_typing_monkeys.pml:49 - [(!(experiment_over))] (0:0:0 - 1)
		IfNotBlocked
		reached[0][3] = 1;
		if (!( !(((int)now.experiment_over))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 74: // STATE 4 - ..\\..\\models\\01_part1_typing_monkeys.pml:49 - [typed!letter] (0:0:0 - 1)
		IfNotBlocked
		reached[0][4] = 1;
		if (q_len(now.typed))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.typed);
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->letter)); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.typed, 0, ((int)((P0 *)_this)->letter), 1);
		{ boq = now.typed; };
		_m = 2; goto P999; /* 0 */
	case 75: // STATE 8 - ..\\..\\models\\01_part1_typing_monkeys.pml:51 - [-end-] (0:0:0 - 3)
		IfNotBlocked
		reached[0][8] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */
	case  _T5:	/* np_ */
		if (!((!(trpt->o_pm&4) && !(trpt->tau&128))))
			continue;
		/* else fall through */
	case  _T2:	/* true */
		_m = 3; goto P999;
#undef rand
	}

