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

		 /* CLAIM p3 */
	case 3: // STATE 1 - _spin_nvr.tmp:19 - [((!(!(elected))&&!((elected&&(elected_id==(4-1))))))] (8:0:0 - 1)
		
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
		reached[4][1] = 1;
		if (!(( !( !(((int)now.elected)))&& !((((int)now.elected)&&(((int)now.elected_id)==(4-1)))))))
			continue;
		/* merge: assert(!((!(!(elected))&&!((elected&&(elected_id==(4-1)))))))(0, 2, 8) */
		reached[4][2] = 1;
		spin_assert( !(( !( !(((int)now.elected)))&& !((((int)now.elected)&&(((int)now.elected_id)==(4-1)))))), " !(( !( !(elected))&& !((elected&&(elected_id==(4-1))))))", II, tt, t);
		/* merge: .(goto)(0, 9, 8) */
		reached[4][9] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 4: // STATE 4 - _spin_nvr.tmp:20 - [(!(!(elected)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported4 = 0;
			if (verbose && !reported4)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported4 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported4 = 0;
			if (verbose && !reported4)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported4 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][4] = 1;
		if (!( !( !(((int)now.elected)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 11 - _spin_nvr.tmp:25 - [(!((elected&&(elected_id==(4-1)))))] (16:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported11 = 0;
			if (verbose && !reported11)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported11 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported11 = 0;
			if (verbose && !reported11)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported11 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][11] = 1;
		if (!( !((((int)now.elected)&&(((int)now.elected_id)==(4-1))))))
			continue;
		/* merge: assert(!(!((elected&&(elected_id==(4-1))))))(0, 12, 16) */
		reached[4][12] = 1;
		spin_assert( !( !((((int)now.elected)&&(((int)now.elected_id)==(4-1))))), " !( !((elected&&(elected_id==(4-1)))))", II, tt, t);
		/* merge: .(goto)(0, 17, 16) */
		reached[4][17] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 6: // STATE 20 - _spin_nvr.tmp:30 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported20 = 0;
			if (verbose && !reported20)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported20 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported20 = 0;
			if (verbose && !reported20)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported20 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][20] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* CLAIM p2 */
	case 7: // STATE 1 - _spin_nvr.tmp:10 - [(!((leaders_count<=1)))] (6:0:0 - 1)
		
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
		if (!( !((((int)now.leaders_count)<=1))))
			continue;
		/* merge: assert(!(!((leaders_count<=1))))(0, 2, 6) */
		reached[3][2] = 1;
		spin_assert( !( !((((int)now.leaders_count)<=1))), " !( !((leaders_count<=1)))", II, tt, t);
		/* merge: .(goto)(0, 7, 6) */
		reached[3][7] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 8: // STATE 10 - _spin_nvr.tmp:15 - [-end-] (0:0:0 - 1)
		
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

		 /* CLAIM p1 */
	case 9: // STATE 1 - _spin_nvr.tmp:4 - [(!(elected))] (0:0:0 - 1)
		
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
		reached[2][1] = 1;
		if (!( !(((int)now.elected))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 6 - _spin_nvr.tmp:6 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported6 = 0;
			if (verbose && !reported6)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported6 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported6 = 0;
			if (verbose && !reported6)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported6 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[2][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 11: // STATE 1 - .\\today_practices\\leader_lcr.pml:44 - [((i<4))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][1] = 1;
		if (!((((int)((P1 *)_this)->i)<4)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 2 - .\\today_practices\\leader_lcr.pml:45 - [(run node(ring[i],ring[((i+1)%4)],i))] (0:0:0 - 1)
		IfNotBlocked
		reached[1][2] = 1;
		if (!(addproc(II, 1, 0, now.ring[ Index(((int)((P1 *)_this)->i), 4) ], now.ring[ Index(((((int)((P1 *)_this)->i)+1)%4), 4) ], ((int)((P1 *)_this)->i))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 13: // STATE 3 - .\\today_practices\\leader_lcr.pml:46 - [i = (i+1)] (0:0:1 - 1)
		IfNotBlocked
		reached[1][3] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->i);
		((P1 *)_this)->i = (((int)((P1 *)_this)->i)+1);
#ifdef VAR_RANGES
		logval(":init::i", ((int)((P1 *)_this)->i));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 10 - .\\today_practices\\leader_lcr.pml:50 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[1][10] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC node */
	case 15: // STATE 1 - .\\today_practices\\leader_lcr.pml:15 - [out!CANDIDATE,id] (0:0:0 - 1)
		IfNotBlocked
		reached[0][1] = 1;
		if (q_full(((P0 *)_this)->out))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P0 *)_this)->out);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->id)); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P0 *)_this)->out, 0, 2, ((int)((P0 *)_this)->id), 2);
		_m = 2; goto P999; /* 0 */
	case 16: // STATE 2 - .\\today_practices\\leader_lcr.pml:18 - [in?CANDIDATE,v] (0:0:1 - 1)
		reached[0][2] = 1;
		if (q_len(((P0 *)_this)->in) == 0) continue;

		XX=1;
		if (2 != qrecv(((P0 *)_this)->in, 0, 0, 0)) continue;
		(trpt+1)->bup.oval = ((int)((P0 *)_this)->v);
		;
		((P0 *)_this)->v = qrecv(((P0 *)_this)->in, XX-1, 1, 1);
#ifdef VAR_RANGES
		logval("node:v", ((int)((P0 *)_this)->v));
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P0 *)_this)->in);
			sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P0 *)_this)->v)); strcat(simvals, simtmp);
		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 17: // STATE 3 - .\\today_practices\\leader_lcr.pml:20 - [((v>id))] (0:0:0 - 1)
		IfNotBlocked
		reached[0][3] = 1;
		if (!((((int)((P0 *)_this)->v)>((int)((P0 *)_this)->id))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 4 - .\\today_practices\\leader_lcr.pml:20 - [out!CANDIDATE,v] (0:0:0 - 1)
		IfNotBlocked
		reached[0][4] = 1;
		if (q_full(((P0 *)_this)->out))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P0 *)_this)->out);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->v)); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P0 *)_this)->out, 0, 2, ((int)((P0 *)_this)->v), 2);
		_m = 2; goto P999; /* 0 */
	case 19: // STATE 5 - .\\today_practices\\leader_lcr.pml:21 - [((v<id))] (0:0:1 - 1)
		IfNotBlocked
		reached[0][5] = 1;
		if (!((((int)((P0 *)_this)->v)<((int)((P0 *)_this)->id))))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: v */  (trpt+1)->bup.oval = ((P0 *)_this)->v;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P0 *)_this)->v = 0;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 7 - .\\today_practices\\leader_lcr.pml:22 - [((v==id))] (0:0:1 - 1)
		IfNotBlocked
		reached[0][7] = 1;
		if (!((((int)((P0 *)_this)->v)==((int)((P0 *)_this)->id))))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: v */  (trpt+1)->bup.oval = ((P0 *)_this)->v;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P0 *)_this)->v = 0;
		_m = 3; goto P999; /* 0 */
	case 21: // STATE 8 - .\\today_practices\\leader_lcr.pml:24 - [elected = 1] (0:12:3 - 1)
		IfNotBlocked
		reached[0][8] = 1;
		(trpt+1)->bup.ovals = grab_ints(3);
		(trpt+1)->bup.ovals[0] = ((int)now.elected);
		now.elected = 1;
#ifdef VAR_RANGES
		logval("elected", ((int)now.elected));
#endif
		;
		/* merge: elected_id = id(12, 9, 12) */
		reached[0][9] = 1;
		(trpt+1)->bup.ovals[1] = ((int)now.elected_id);
		now.elected_id = ((int)((P0 *)_this)->id);
#ifdef VAR_RANGES
		logval("elected_id", ((int)now.elected_id));
#endif
		;
		/* merge: leaders_count = (leaders_count+1)(12, 10, 12) */
		reached[0][10] = 1;
		(trpt+1)->bup.ovals[2] = ((int)now.leaders_count);
		now.leaders_count = (((int)now.leaders_count)+1);
#ifdef VAR_RANGES
		logval("leaders_count", ((int)now.leaders_count));
#endif
		;
		_m = 3; goto P999; /* 2 */
	case 22: // STATE 12 - .\\today_practices\\leader_lcr.pml:28 - [out!LEADER,id] (0:0:0 - 1)
		IfNotBlocked
		reached[0][12] = 1;
		if (q_full(((P0 *)_this)->out))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P0 *)_this)->out);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->id)); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P0 *)_this)->out, 0, 1, ((int)((P0 *)_this)->id), 2);
		_m = 2; goto P999; /* 0 */
	case 23: // STATE 15 - .\\today_practices\\leader_lcr.pml:31 - [in?LEADER,v] (0:0:1 - 1)
		reached[0][15] = 1;
		if (q_len(((P0 *)_this)->in) == 0) continue;

		XX=1;
		if (1 != qrecv(((P0 *)_this)->in, 0, 0, 0)) continue;
		(trpt+1)->bup.oval = ((int)((P0 *)_this)->v);
		;
		((P0 *)_this)->v = qrecv(((P0 *)_this)->in, XX-1, 1, 1);
#ifdef VAR_RANGES
		logval("node:v", ((int)((P0 *)_this)->v));
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P0 *)_this)->in);
			sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P0 *)_this)->v)); strcat(simvals, simtmp);
		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 24: // STATE 16 - .\\today_practices\\leader_lcr.pml:33 - [((v!=id))] (0:0:1 - 1)
		IfNotBlocked
		reached[0][16] = 1;
		if (!((((int)((P0 *)_this)->v)!=((int)((P0 *)_this)->id))))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: id */  (trpt+1)->bup.oval = ((P0 *)_this)->id;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P0 *)_this)->id = 0;
		_m = 3; goto P999; /* 0 */
	case 25: // STATE 17 - .\\today_practices\\leader_lcr.pml:33 - [out!LEADER,v] (0:0:0 - 1)
		IfNotBlocked
		reached[0][17] = 1;
		if (q_full(((P0 *)_this)->out))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P0 *)_this)->out);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->v)); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P0 *)_this)->out, 0, 1, ((int)((P0 *)_this)->v), 2);
		_m = 2; goto P999; /* 0 */
	case 26: // STATE 26 - .\\today_practices\\leader_lcr.pml:38 - [-end-] (0:0:0 - 5)
		IfNotBlocked
		reached[0][26] = 1;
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

