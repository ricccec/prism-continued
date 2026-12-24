	ctxt "Fiamma" ; species name
	done
	dw 9, 250 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Una volta accumu-"
	next "lato abbastanza"
	next "calore, il suo"
	done
.page2
	ctxt "corpo può raggiun-"
	next "gere fino a"
	next "@"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt "900 gradi C."
	done
.imperial_entry
	ctxt "1.650 gradi F."
	done
