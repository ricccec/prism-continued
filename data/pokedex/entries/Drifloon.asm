	ctxt "Palloncino" ; species name
	done
	dw 4, 12 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Un #mon nato"
	next "dagli spiriti di"
	next "persone e #mon."
	done
.page2
	ctxt "Adora le stagioni"
	next "umide e piovose."
	done
