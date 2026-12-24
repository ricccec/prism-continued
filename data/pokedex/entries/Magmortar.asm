	ctxt "Esplosione" ; species name
	done
	dw 16, 680 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Quando lancia"
	next "@"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt "palle di fuoco a"
	next "2.000 gradi C, il"
	done
.imperial_entry
	ctxt "palle di fuoco a"
	next "3.600 gradi F, il"
	done
.page2
	ctxt "suo corpo diventa"
	next "biancastro per il"
	next "calore intenso."
	done
