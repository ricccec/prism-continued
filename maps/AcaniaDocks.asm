AcaniaDocks_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, AcaniaDocks_SetFlyFlag

AcaniaDocks_SetFlyFlag:
	setflag ENGINE_FLYPOINT_ACANIA_DOCKS
	return

AcaniaDocksTownSign:
	ctxt "Il molo che apre"
	next "al mondo"
	done

AcaniaDocksLighthouseSign:
	ctxt "Faro"
	next "del Fuoco"
	done

AcaniaDocksGymSign:
	ctxt "Palestra Acania"
	next "Capo: Ayaka"
	nl   ""
	next "L'Allenatrice"
	next "tossica!"
	done

AcaniaDocksNPC1:
	ctxt "Il mio Eevee si è"
	line "evoluto in Glaceon"
	para "mentre lo allenavo"
	line "duramente nel"
	cont "Clathrite Tunnel."

	para "L'Eevee di mia"
	line "moglie invece è"
	cont "diventato Leafeon!"

	para "Non so il perché,"
	line "ma la mia teoria"
	para "è che eravamo in"
	line "zone del tutto"
	cont "diverse."
	done

AcaniaDocksNPC2:
	ctxt "Vedi il faro"
	line "laggiù?"

	para "I Guardiani, tanto"
	line "tempo fa, ne"
	cont "vietarono la"
	cont "costruzione."

	para "Chissà dove sono"
	line "ora, o se siano"
	para "ancora vivi<...>"
	done

AcaniaDocksNPC3:
	ctxt "È assurdo!"

	para "Qui una volta"
	line "c'era solo mare!"

	para "Chissà dove sarà"
	line "la prossima città"
	cont "di Naljo?"
	done

AcaniaDocksNPC4:
	faceplayer
	checkevent EVENT_ACANIA_TM_44
	sif false, then
		opentext
		writetext .giveTM
		givetm TM_REST + RECEIVED_TM
		setevent EVENT_ACANIA_TM_44
	sendif
	jumptext .describeTM

.giveTM
	ctxt "Il mare calmo è"
	line "così rilassante."

	para "Potrei dormire"
	line "qui in piedi,"
	cont "solo a guardarlo."

	para "Con questa, anche"
	line "i tuoi #mon"
	cont "possono dormire."
	sdone

.describeTM
	ctxt "La MT44 è Riposo."

	para "Il tuo #mon si"
	line "addormenta e"
	para "recupera tutti"
	line "i suoi PS!"
	done

AcaniaDocks_MapEventHeader:: db 0, 0

.Warps
	db 8
	warp_def 15, 7, 1, ACANIA_POKECENTER
	warp_def 9, 3, 1, ACANIA_MART
	warp_def 19, 7, 1, ROUTE_81_NORTHGATE
	warp_def 19, 8, 2, ROUTE_81_NORTHGATE
	warp_def 9, 16, 1, ACANIA_GYM
	warp_def 5, 28, 1, ACANIA_LIGHTHOUSE_F1
	warp_def 15, 13, 1, ACANIA_HOUSE
	warp_def 11, 23, 1, ACANIA_TM63

.CoordEvents
	db 0

.BGEvents
	db 3
	signpost 8, 10, SIGNPOST_LOAD, AcaniaDocksTownSign
	signpost 10, 30, SIGNPOST_LOAD, AcaniaDocksLighthouseSign
	signpost 10, 18, SIGNPOST_LOAD, AcaniaDocksGymSign

.ObjectEvents
	db 4
	person_event SPRITE_POKEFAN_M, 16, 10, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AcaniaDocksNPC1, EVENT_ACANIA_DOCKS_NPC_1
	person_event SPRITE_GRAMPS, 14, 30, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AcaniaDocksNPC2, -1
	person_event SPRITE_FISHER, 13, 17, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8, PERSONTYPE_TEXTFP, 0, AcaniaDocksNPC3, EVENT_ACANIA_DOCKS_NPC_3
	person_event SPRITE_LASS, 9, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, AcaniaDocksNPC4, -1
