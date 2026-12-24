	ctxt "Cranioso" ; species name
	done
	dw 16, 1025 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Ha il cranio duro"
	next "come il ferro. È"
	next "un bruto che"
	done
.page2
	ctxt "abbatte gli alberi"
	next "della giungla per"
	next "cacciare le prede."
	done
