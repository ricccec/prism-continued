	ctxt "Spuntoni" ; species name
	done
	dw 10, 1150 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Ricorda solo una"
	next "cosa alla volta."
	next "Quando parte alla"
	done
.page2
	ctxt "carica, dimentica"
	next "perché è partito."
	done
