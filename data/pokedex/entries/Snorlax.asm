	ctxt "Dormiglione" ; species name
	done
	dw 21, 4600 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Lo stomaco di"
	next "questo #mon è"
	next "così robusto che"
	done
.page2
	ctxt "neanche il cibo"
	next "ammuffito o marcio"
	next "gli fa effetto."
	done
