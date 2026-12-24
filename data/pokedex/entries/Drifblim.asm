	ctxt "Dirigibile" ; species name
	done
	dw 12, 150 ; height, weight

	db .page2 - .page1
.page1
	ctxt "In volo trasporta"
	next "persone e #mon,"
	next "ma siccome va"
	done
.page2
	ctxt "alla deriva, può"
	next "finire ovunque."
	done
