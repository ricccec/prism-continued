	ctxt "Pesce" ; species name
	done
	dw 9, 100 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Questo #mon è"
	next "debole e patetico:"
	next "le forti correnti"
	done
.page2
	ctxt "dei fiumi lo"
	next "trascinano via"
	next "facilmente."
	done
