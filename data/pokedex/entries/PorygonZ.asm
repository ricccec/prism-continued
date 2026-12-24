	ctxt "Virtuale" ; species name
	done
	dw 9, 340 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Il suo programma"
	next "fu modificato per"
	next "operare in altre"
	done
.page2
	ctxt "dimensioni, ma"
	next "qualcosa non andò"
	next "come previsto."
	done
