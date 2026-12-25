	ctxt "Elettrico" ; species name
	done
	dw 16, 526 ; height, weight

	db .page2 - .page1
.page1
	ctxt "È un leggendario"
	next "#mon uccello."
	next "Si dice che i"
	done
.page2
	ctxt "fulmini del suo"
	next "batter d'ali"
	next "causino i"
	next "temporali estivi."
	done
