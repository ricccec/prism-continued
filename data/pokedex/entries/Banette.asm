	ctxt "Marionetta" ; species name
	done
	dw 11, 125 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Bambola divenuta"
	next "#mon per il"
	next "rancore di essere"
	done
.page2
	ctxt "stata gettata via."
	next "Cerca il bimbo che"
	next "l'abbandonò."
	done
