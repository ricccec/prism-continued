	ctxt "Psico" ; species name
	done
	dw 15, 480 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Ha un QI di 5000."
	next "Fa moltissimi"
	next "calcoli per"
	done
.page2
	ctxt "ottenere un van-"
	next "taggio in ogni"
	next "lotta."
	done
