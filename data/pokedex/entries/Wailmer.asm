	ctxt "Balenottero" ; species name
	done
	dw 20, 1300 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Nei giorni di sole"
	next "va in spiaggia a"
	next "rimbalzare come"
	done
.page2
	ctxt "una palla. Spruzza"
	next "acqua dal naso."
	done
