AcaniaLighthouseF2_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AcaniaLighthouseF2OldMan:
	faceplayer
	opentext
	checkevent EVENT_GIVEN_HM03
	sif true
		jumptextfaceplayer .thanks_text
	writetext .give_HM_text
	givetm HM_SURF + RECEIVED_TM
	setevent EVENT_GIVEN_HM03
	jumptext .explain_HM_text

.thanks_text
	ctxt "Grazie per aver"
	line "dedicato tempo a"
	para "un vecchio a cui"
	line "resta soltanto"
	para "questo faro<...>"
	done

.give_HM_text
	ctxt "Salve, giovane!"

	para "Ti manda Nobu?"

	para "<...>"

	para "Se ho visto il"
	line "Guardiano di"
	cont "Naljo, Varaneous?"

	para "Sì, l'ho visto."

	para "Mi occupo io di"
	line "questo faro, e"
	cont "vedo tutto."

	para "Varaneous è"
	line "andato a"
	cont "Saxifrage,"
	para "l'isola prigione"
	line "a sud-est."

	para "Pare che voglia"
	line "risvegliare"
	para "Fambaco, che vi"
	line "dorme da secoli."

	para "Hmm<...> mi sa che ti"
	line "serve aiuto per"
	cont "arrivarci."

	para "Questa MN dovrebbe"
	line "esserti utile."
	sdone

.explain_HM_text
	ctxt "La MN03 è Surf."

	para "Con questa mossa"
	line "i #mon nuotano"
	cont "sull'acqua."
	sdone

AcaniaLighthouseF2FireWithDisc:
	opentext
	writetext .askWater
	yesorno
	sif false
.exit
		closetextend
	checkpokemontype WATER
	anonjumptable
	dw .notWater
	dw .foundWater
	dw .exit

.askWater
	ctxt "Il fuoco tiene"
	line "acceso il"
	cont "faro."

	para "Meglio non"
	line "toccarlo!"

	para "Un momento<...>"

	para "Sembra esserci"
	line "qualcosa qui"
	cont "dentro."

	para "Spegnere il fuoco"
	line "con un #mon o"
	cont "una mossa Acqua?"
	done

.notWater
	jumptext .notWaterText
.notWaterText
	ctxt "Non è un #mon"
	line "o una mossa"
	cont "Acqua."
	done

.foundWater
	giveitem DUBIOUS_DISC, 1
	sif false
		jumptext .fullBagText
	writetext .doused
	disappear 3
	waitbutton
	setevent EVENT_ACANIA_LIGHTHOUSE_FIRE
	jumptext .gotDisc

.fullBagText
	ctxt "Prima fai un po'"
	line "di spazio."
	done

.doused
	ctxt "Fuoco spento!"
	done

.gotDisc
	ctxt "Wow, è un"
	line "Dubbiodisco!"

	para "Dev'essere molto"
	line "resistente per"
	para "sopravvivere a"
	line "quel fuoco<...>"

	para "Ci sarà un motivo"
	line "se qualcuno ha"
	para "provato a"
	line "bruciarlo<...>"
	done

AcaniaLighthouseF2Fire:
	ctxt "Il fuoco tiene"
	line "acceso il"
	cont "faro."

	para "Meglio non"
	line "toccarlo!"
	done

AcaniaLighthouseF2_MapEventHeader:: db 0, 0

.Warps
	db 1
	warp_def 7, 9, 3, ACANIA_LIGHTHOUSE_F1

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 9
	person_event SPRITE_SAGE, 13, 10, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, AcaniaLighthouseF2OldMan, -1
	person_event SPRITE_FIRE, 6, 17, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, AcaniaLighthouseF2FireWithDisc, EVENT_ACANIA_LIGHTHOUSE_FIRE
	person_event SPRITE_FIRE, 11, 17, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
	person_event SPRITE_FIRE, 15, 12, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
	person_event SPRITE_FIRE, 15, 7, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
	person_event SPRITE_FIRE, 11, 2, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
	person_event SPRITE_FIRE, 6, 2, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
	person_event SPRITE_FIRE, 2, 12, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
	person_event SPRITE_FIRE, 2, 7, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, PERSONTYPE_TEXT, 0, AcaniaLighthouseF2Fire, -1
