	ctxt "Gelo" ; species name
	done
	dw 17, 554 ; height, weight

	db .page2 - .page1
.page1
	ctxt "#mon uccello"
	next "leggendario. Vo-"
	next "lando in cielo"
	done
.page2
	ctxt "raffredda l'aria,"
	next "facendo cadere"
	next "la neve."
	done
