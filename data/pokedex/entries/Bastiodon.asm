	ctxt "Schermo" ; species name
	done
	dw 13, 1495 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Schierati fianco"
	next "a fianco, nessun"
	next "nemico li poteva"
	done
.page2
	ctxt "sfondare. Così"
	next "proteggevano i"
	next "loro piccoli."
	done
