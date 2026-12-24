	ctxt "Mutaforma" ; species name
	done
	dw 3, 40 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Se incontra un"
	next "altro Ditto, si"
	next "muove più in"
	done
.page2
	ctxt "fretta del solito"
	next "per duplicarlo"
	next "alla perfezione."
	done
