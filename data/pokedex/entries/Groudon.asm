	ctxt "Continente" ; species name
	done
	dw 35, 9500 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Si dice che questo"
	next "#mon incarni"
	next "la terraferma."
	done
.page2
	ctxt "Si addormentò do-"
	next "po il duello con"
	next "Kyogre."
	done
