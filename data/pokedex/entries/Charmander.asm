	ctxt "Lucertola" ; species name
	done
	dw 6, 85 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Se è in salute,"
	next "la fiamma sulla"
	next "punta della coda"
	done
.page2
	ctxt "arde vigorosa,"
	next "anche se si"
	next "bagna un po'."
	done
