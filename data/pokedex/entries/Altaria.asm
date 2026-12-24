	ctxt "Cinguettio" ; species name
	done
	dw 11, 206 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Se si affeziona a"
	next "una persona,"
	next "l'avvolge con le"
	done
.page2
	ctxt "sue morbide ali e"
	next "canticchia"
	next "dolcemente."
	done
