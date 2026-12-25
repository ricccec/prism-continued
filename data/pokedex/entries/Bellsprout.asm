	ctxt "Fiore" ; species name
	done
	dw 7, 40 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Se nota qualcosa"
	next "che si muove,"
	next "scaglia subito"
	done
.page2
	ctxt "la sua liana con-"
	next "tro l'oggetto."
	done
