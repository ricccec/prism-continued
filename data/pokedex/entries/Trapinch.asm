	ctxt "Trappola" ; species name
	done
	dw 7, 150 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Scava una buca"
	next "conica nella"
	next "sabbia del deserto"
	done
.page2
	ctxt "e sul fondo"
	next "attende che le"
	next "prede vi cadano."
	done
