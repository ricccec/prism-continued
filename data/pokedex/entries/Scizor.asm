	ctxt "Forbice" ; species name
	done
	dw 18, 1180 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Le chele di questo"
	next "#mon contengono"
	next "acciaio: possono"
	done
.page2
	ctxt "ridurre in pezzi"
	next "qualsiasi oggetto"
	next "duro afferrino."
	done
