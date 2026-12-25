	ctxt "Corazza" ; species name
	done
	dw 9, 1200 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Si nutre scavando"
	next "minerale di ferro."
	next "Scontra il corpo"
	done
.page2
	ctxt "d'acciaio contro"
	next "i rivali per il"
	next "territorio."
	done
