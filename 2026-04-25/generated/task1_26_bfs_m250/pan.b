	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* CLAIM p1 */
;
		
	case 3: // STATE 1
		goto R999;

	case 4: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC :init: */

	case 5: // STATE 1
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 6: // STATE 2
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 7: // STATE 3
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 8: // STATE 4
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 9: // STATE 5
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 10: // STATE 6
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 11: // STATE 7
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 12: // STATE 8
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 13: // STATE 9
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 14: // STATE 10
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 15: // STATE 11
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 16: // STATE 12
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 17: // STATE 13
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 18: // STATE 14
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 19: // STATE 15
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 20: // STATE 16
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 21: // STATE 17
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 22: // STATE 18
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 23: // STATE 19
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 24: // STATE 20
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 25: // STATE 21
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 26: // STATE 22
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 27: // STATE 23
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 28: // STATE 24
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 29: // STATE 25
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 30: // STATE 26
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 31: // STATE 27
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 32: // STATE 28
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Reviewer */
;
		;
		
	case 34: // STATE 3
		;
		XX = 1;
		unrecv(now.typed, XX-1, 0, ((int)now.last_char), 1);
		now.last_char = trpt->bup.oval;
		;
		;
		goto R999;
;
		;
		
	case 36: // STATE 5
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 38: // STATE 7
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 40: // STATE 9
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 42: // STATE 11
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 44: // STATE 13
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 46: // STATE 15
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 48: // STATE 17
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 50: // STATE 19
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 52: // STATE 21
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 54: // STATE 23
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 56: // STATE 25
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 58: // STATE 27
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 60: // STATE 29
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 62: // STATE 31
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 64: // STATE 34
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;

	case 65: // STATE 36
		;
		now.matched_pos = trpt->bup.oval;
		;
		goto R999;
;
		;
		;
		;
		;
		;
		
	case 69: // STATE 44
		;
		now.matched = trpt->bup.oval;
		;
		goto R999;

	case 70: // STATE 45
		;
		now.experiment_over = trpt->bup.oval;
		;
		goto R999;

	case 71: // STATE 54
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Monkey */
;
		;
		;
		;
		
	case 74: // STATE 4
		;
		_m = unsend(now.typed);
		;
		goto R999;

	case 75: // STATE 8
		;
		p_restor(II);
		;
		;
		goto R999;
	}

