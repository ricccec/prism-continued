	ctxt "Carbonvivo" ; species name
	done
	dw 7, 214 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Sputa per natura"
	next "@"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_entry
	ret z
	ld hl, .imperial_entry
	ret
.metric_entry
	ctxt "fiamme a 600"
	next "gradi C. Si dice"
	done
.imperial_entry
	ctxt "fiamme a 1.100"
	next "gradi F. Si dice"
	done
.page2
	ctxt "che se ne appaiono"
	next "molti, un'eruzione"
	next "è vicina."
	done
