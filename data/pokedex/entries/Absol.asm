	ctxt "Catastrofe" ; species name
	done
	dw 12, 470 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Avverte i disa-"
	next "stri in arrivo e"
	next "appare davanti"
	done
.page2
	ctxt "alla gente solo"
	next "per avvisarla del"
	next "pericolo."
	done
