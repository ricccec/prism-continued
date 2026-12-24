	ctxt "Bozzolo" ; species name
	done
	dw 7, 99 ; height, weight

	db .page2 - .page1
.page1
	ctxt "È la sua forma"
	next "pre-evoluta. A"
	next "questo stadio sa"
	done
.page2
	ctxt "solo indurirsi:"
	next "resta immobile per"
	next "evitare attacchi."
	done
