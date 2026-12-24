	ctxt "Calciatore" ; species name
	done
	dw 15, 498 ; height, weight

	db .page2 - .page1
.page1
	ctxt "È detto anche il"
	next "Re del Calcio. Con"
	next "le gambe elasti-"
	done
.page2
	ctxt "che esegue ogni"
	next "calcio"
	next "conosciuto."
	done
