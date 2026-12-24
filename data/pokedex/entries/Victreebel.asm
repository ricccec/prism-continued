	ctxt "Moschivoro" ; species name
	done
	dw 17, 155 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Una volta ingerito"
	next "da questo #mon,"
	next "anche l'oggetto"
	done
.page2
	ctxt "più duro si"
	next "scioglie fino a"
	next "sparire."
	done
