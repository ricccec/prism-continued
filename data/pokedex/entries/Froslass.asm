	ctxt "Suolnevoso" ; species name
	done
	dw 13, 266 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Congela le prede"
	next "col suo fiato a @"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt "-60"
	next "gradi C."
	done
.imperial_entry
	ctxt "-58"
	next "gradi F."
	done
.page2
	ctxt "Si dice che poi"
	next "esponga le prede"
	next "in segreto."
	done
