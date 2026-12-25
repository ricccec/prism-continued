	ctxt "Uccello" ; species name
	done
	dw 15, 395 ; height, weight

	db .page2 - .page1
.page1
	ctxt "La vista"
	next "eccezionale gli fa"
	next "scorgere i guizzi"
	done
.page2
	ctxt "dei Magikarp anche"
	next "volando a"
	next "@"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt "1.000 metri."
	done
.imperial_entry
	ctxt "3.300 piedi."
	done
