	ctxt "Pesce" ; species name
	done
	dw 6, 74 ; height, weight

	db .page2 - .page1
.page1
	ctxt "È un #mon"
	next "brutto e trasan-"
	next "dato, ma è molto"
	done
.page2
	ctxt "resistente e so-"
	next "pravvive con poca"
	next "acqua."
	done
