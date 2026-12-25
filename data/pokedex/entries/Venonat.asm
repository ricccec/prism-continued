	ctxt "Insetto" ; species name
	done
	dw 10, 300 ; height, weight

	db .page2 - .page1
.page1
	ctxt "I piccoli insetti"
	next "di cui si nutre"
	next "escono solo di"
	done
.page2
	ctxt "notte: dorme nel"
	next "cavo di un albero"
	next "fino al tramonto."
	done
