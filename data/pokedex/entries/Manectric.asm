	ctxt "Scarica" ; species name
	done
	dw 15, 402 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Il suo nido si"
	next "trova dove cade un"
	next "fulmine."
	done
.page2
	ctxt "Dalla criniera"
	next "emette di continuo"
	next "elettricità."
	done
