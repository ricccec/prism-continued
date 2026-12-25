	ctxt "Virtuale" ; species name
	done
	dw 6, 325 ; height, weight

	db .page2 - .page1
.page1
	ctxt "Questo #mon"
	next "creato dall'uomo è"
	next "frutto di nuove"
	done
.page2
	ctxt "tecnologie. Può"
	next "avere reazioni non"
	next "programmate."
	done
