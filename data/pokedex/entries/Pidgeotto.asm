	ctxt "Uccello" ; species name
	done
	dw 11, 300 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Vola lentamente in"
	next "cerchio, tenendo"
	next "sempre d'occhio"
	done
.page2
	ctxt "le sue prede."
	done
