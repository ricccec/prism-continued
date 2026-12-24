	ctxt "Tartaghina" ; species name
	done
	dw 5, 90 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Se si sente"
	next "minacciato, ritira"
	next "le zampe nel"
	done
.page2
	ctxt "guscio e spruzza"
	next "acqua dalla bocca."
	done
