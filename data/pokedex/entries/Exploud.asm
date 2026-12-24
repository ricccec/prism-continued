	ctxt "Chiasso" ; species name
	done
	dw 15, 840 ; height, weight

	db .page2 - .page1
.page1
	ctxt "I suoi ululati si"
	next "sentono a oltre @"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt "dieci"
	next "chilometri."
	done
.imperial_entry
	ctxt "sei"
	next "miglia."
	done
.page2
	ctxt "Emette suoni di"
	next "ogni tipo dai fori"
	next "sul suo corpo."
	done
