	ctxt "Pipistrello" ; species name
	done
	dw 16, 550 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Quando affonda le"
	next "zanne nella preda,"
	next "in un attimo beve"
	done
.page2
	ctxt "d'un fiato più"
	next "di@"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt ""
	next "300 ml di sangue."
	done
.imperial_entry
	ctxt " 10"
	next "once di sangue."
	done
