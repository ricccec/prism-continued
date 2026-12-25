	ctxt "Fiamma" ; species name
	done
	dw 20, 600 ; height, weight

	db .page2 - .page1
.page1
	ctxt "È un leggendario"
	next "#mon uccello."
	next "Si dice che migri"
	done
.page2
	ctxt "da sud assieme"
	next "alla primavera."
	done
