OxalisCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_OXALIS_CITY
	return

OxalisCitySalonSign:
	ctxt "Trova i vestiti"
	next "fatti apposta"
	next "per te!"
	done

OxalisCityCitySign:
	ctxt "La città degli"
	next "Allenatori"
	next "in erba"
	done

OxalisCityGymSign:
	ctxt "Palestra #mon"
	next "Capo: Josiah"
	next ""
	next "Troppo caldo da"
	next "maneggiare!"
	done

OxalisCityHappinessRaterSign:
	ctxt "Scopri quanto"
	next "sono davvero"
	next "felici i tuoi"
	next "#mon"
	done

OxalisCityTrainerHallSign:
	ctxt "Sala Allenatori"
	next "esordienti."
	next "Il posto giusto"
	next "per iniziare!"
	done

OxalisCityIslandSign:
	signpostheader 6
	done

OxalisCityNPC1:
	ctxt "C'è gente proprio"
	line "arrogante, di"
	cont "questi tempi."

	para "Josiah è il"
	line "nostro Capopale-"
	para "stra, e lo si può"
	line "descrivere con"
	cont "una sola parola."

	para "<...>"

	para "Idiota."
	done

OxalisCityNPC2:
	ctxt "Vedi il mio"
	line "vestito rosa?"

	para "Favoloso, vero!?"

	para "Me l'hanno fatto"
	line "su misura al"
	cont "Salone locale."

	para "È il Salone più"
	line "alla moda di"
	cont "tutta Naljo!"

	para "Ti fanno anche il"
	line "trucco!"

	para "Provalo!"
	done

OxalisCityNPC3:
	ctxt "Qui vive una"
	line "donna."

	para "Sa dirti quanto"
	line "sono felici i"
	cont "tuoi #mon."
	done

OxalisCityNPC4:
	ctxt "Hmm<...>"

	para "Questa città è"
	line "proprio"
	cont "cresciuta<...>"
	done

OxalisCityNPC5:
	ctxt "Là fuori deve"
	line "esserci di più"
	para "di quello che ci"
	line "raccontano<...>"
	done

OxalisCityNPC6:
	ctxt "Questa casa ha"
	line "due passaggi"
	cont "sotterranei."

	para "Fu costruita per"
	line "collegare Oxalis"
	para "ai monti del"
	line "Percorso 73."

	para "Ultimamente gli"
	line "Allenatori si"
	para "radunano lì"
	line "dentro."

	para "Un tizio ogni"
	line "tanto regala"
	cont "perfino #mon!"
	done

OxalisCityNPC7:
	ctxt "Te lo dico io,"
	line "questo posto<...>"

	para "Cioè, se provi a"
	line "essere gentile da"
	cont "queste parti<...>"

	para "Tipo, dici"
	line "<``>ciao!<''><...>"
	para "<...>o <``>buon-"
	line "giorno!<''><...>"
	para "<...>e ti si ritorce"
	line "tutto contro."

	para "<``>Lasciami stare!<''>"
	line "<``>Sparisci!<''>"
	cont "<``>Non toccarmi!<''>"

	para "Conosco gente di"
	line "Johto e Rijon."

	para "Molto più"
	line "tranquilla."

	para "Dici <``>yo!<''> e ti"
	line "rispondono <``>ehi!<''>"

	para "Allora perché a"
	line "Naljo sono tutti"
	cont "così snob?"
	done

OxalisCity_MapEventHeader:: db 0, 0

.Warps: db 11
	warp_def 7, 12, 1, OXALIS_SALON
	warp_def 23, 27, 1, ROUTE_73_GATE	; FIXME
	warp_def 21, 33, 1, HAPPINESS_RATER
	warp_def 31, 23, 5, ROUTE_72_GATE
	warp_def 15, 22, 1, OXALIS_GYM
	warp_def 1, 21, 3, ROUTE_73_GATE
	warp_def 13, 37, 1, OXALIS_POKECENTER
	warp_def 5, 37, 8, TRAINER_HOUSE
	warp_def 5, 29, 1, TRAINER_HOUSE
	warp_def 31, 24, 6, ROUTE_72_GATE
	warp_def 19, 12, 2, OXALIS_MART

.CoordEvents: db 0

.BGEvents: db 7
	signpost 9, 15, SIGNPOST_LOAD, OxalisCitySalonSign
	signpost 25, 23, SIGNPOST_LOAD, OxalisCityCitySign
	signpost 17, 21, SIGNPOST_LOAD, OxalisCityGymSign
	signpost 23, 35, SIGNPOST_LOAD, OxalisCityHappinessRaterSign
	signpost 6, 30, SIGNPOST_LOAD, OxalisCityTrainerHallSign
	signpost 7, 19, SIGNPOST_JUMPSTD, qrcode, QR_OXALIS
	signpost 29, 23, SIGNPOST_LOAD, OxalisCityIslandSign

.ObjectEvents: db 7
	person_event SPRITE_GRAMPS, 18, 22, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OxalisCityNPC1, -1
	person_event SPRITE_TEACHER, 10, 12, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, OxalisCityNPC2, -1
	person_event SPRITE_LASS, 24, 32, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OxalisCityNPC3, -1
	person_event SPRITE_GRAMPS, 28, 16, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OxalisCityNPC4, -1
	person_event SPRITE_YOUNGSTER, 22, 8, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OxalisCityNPC5, -1
	person_event SPRITE_YOUNGSTER, 6, 27, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OxalisCityNPC6, -1
	person_event SPRITE_ROCKER, 13, 32, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OxalisCityNPC7, -1
