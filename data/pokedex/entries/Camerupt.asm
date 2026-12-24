	ctxt "Eruzione" ; species name
	done
	dw 19, 2200 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Ha dei vulcani"
	next "sul dorso. Se il"
	next "magma si accumula"
	done
.page2
	ctxt "nel corpo, freme"
	next "e poi erutta"
	next "con violenza."
	done
