	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* CLAIM p3 */
;
		
	case 3: // STATE 1
		goto R999;
;
		;
		;
		
	case 5: // STATE 11
		goto R999;

	case 6: // STATE 20
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* CLAIM p2 */
;
		
	case 7: // STATE 1
		goto R999;

	case 8: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* CLAIM p1 */
;
		;
		
	case 10: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC :init: */
;
		;
		
	case 12: // STATE 2
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 13: // STATE 3
		;
		((P1 *)_this)->i = trpt->bup.oval;
		;
		goto R999;

	case 14: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC node */

	case 15: // STATE 1
		;
		_m = unsend(((P0 *)_this)->out);
		;
		goto R999;

	case 16: // STATE 2
		;
		XX = 1;
		unrecv(((P0 *)_this)->in, XX-1, 0, 2, 1);
		unrecv(((P0 *)_this)->in, XX-1, 1, ((int)((P0 *)_this)->v), 0);
		((P0 *)_this)->v = trpt->bup.oval;
		;
		;
		goto R999;
;
		;
		
	case 18: // STATE 4
		;
		_m = unsend(((P0 *)_this)->out);
		;
		goto R999;

	case 19: // STATE 5
		;
	/* 0 */	((P0 *)_this)->v = trpt->bup.oval;
		;
		;
		goto R999;

	case 20: // STATE 7
		;
	/* 0 */	((P0 *)_this)->v = trpt->bup.oval;
		;
		;
		goto R999;

	case 21: // STATE 10
		;
		now.leaders_count = trpt->bup.ovals[2];
		now.elected_id = trpt->bup.ovals[1];
		now.elected = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 3);
		goto R999;

	case 22: // STATE 12
		;
		_m = unsend(((P0 *)_this)->out);
		;
		goto R999;

	case 23: // STATE 15
		;
		XX = 1;
		unrecv(((P0 *)_this)->in, XX-1, 0, 1, 1);
		unrecv(((P0 *)_this)->in, XX-1, 1, ((int)((P0 *)_this)->v), 0);
		((P0 *)_this)->v = trpt->bup.oval;
		;
		;
		goto R999;

	case 24: // STATE 16
		;
	/* 0 */	((P0 *)_this)->id = trpt->bup.oval;
		;
		;
		goto R999;

	case 25: // STATE 17
		;
		_m = unsend(((P0 *)_this)->out);
		;
		goto R999;

	case 26: // STATE 26
		;
		p_restor(II);
		;
		;
		goto R999;
	}

