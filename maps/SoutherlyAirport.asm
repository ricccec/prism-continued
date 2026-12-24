SoutherlyAirport_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SoutherlyAirportNPC1:
	ctxt "Volare in aereo è"
	line "emozionante!"

	para "Nel mondo ci sono"
	line "#mon di ogni"
	cont "tipo."

	para "E io voglio"
	line "vederne il più"
	cont "possibile!"
	done

SoutherlyAirportNPC2:
	ctxt "Ciao, giovane!"

	para "Ho girato il"
	line "mondo intero!"

	para "Dimmi una regione"
	line "e ci sono stato!"
	done

SoutherlyAirportNPC3:
	ctxt "Una volta rifatto"
	line "l'aeroporto di"
	para "Fiordoropoli,"
	line "potremo volare"
	cont "fino a Johto!"

	para "Io odio prendere"
	line "il treno."

	para "Non ha alcuna"
	line "classe!"
	done

SoutherlyAirportPilot:
	opentext
	checkitem MYSTERY_TCKT
	sif false
		jumptext .introduction_text
	checkevent EVENT_PRESENTED_MYSTERY_TICKET
	sif false, then
		setevent EVENT_PRESENTED_MYSTERY_TICKET
		writetext .first_time_mystery_ticket_text
	selse
		writetext .want_to_go_text
	sendif
	yesorno
	sif false
		jumptext .declined_text
	writetext .leaving_text
	special FadeOutPalettes
	playwaitsfx SFX_SWORDS_DANCE
	playwaitsfx SFX_THUNDER
	wait 5
	warp MYSTERY_ZONE_AIRPORT, 3, 9
	end

.introduction_text
	ctxt "Salve, salve!"

	para "Se mai vorrai"
	line "volare da qualche"
	para "parte, torna con"
	line "un biglietto"
	cont "aereo."

	para "Ti porteremo"
	line "ovunque in un"
	cont "baleno!"
	done

.first_time_mystery_ticket_text
	ctxt "Un momento."

	para "<...>"

	para "Sto leggendo"
	line "bene?"

	para "<...>"

	para "No, è autentico."

	para "Questo è proprio"
	line "un biglietto per"
	para "la Zona"
	line "Misteriosa."

	para "La Zona"
	line "Misteriosa ospita"
	para "alcuni dei"
	line "migliori"
	para "Allenatori di"
	line "#mon al mondo!"

	para "Devi essere un"
	line "Allenatore molto"
	cont "abile!"

	para "Beh, posso"
	line "portarti lì"
	cont "subito."

	para "Vuoi andarci?"
	done

.want_to_go_text
	ctxt "Vuoi volare alla"
	line "Zona Misteriosa?"
	done

.leaving_text
	ctxt "Bene, si parte!"
	sdone

.declined_text
	ctxt "Che peccato."

	para "Non capita spesso"
	line "di portare gente"
	para "alla Zona"
	line "Misteriosa!"
	done

SoutherlyCityAirportCheckInSign:
	ctxt "Aeroporto"
	nl   ""
	next "Check-in e"
	next "imbarco"
	done

SoutherlyCityAirportWarningSign:
	ctxt "Tenete i bagagli"
	next "sempre con voi."
	next "Segnalate subito"
	next "ogni attività"
	next "sospetta!"
	done

SoutherlyCityAirportGuard:
	ctxt "Spiacente, senza"
	line "check-in non puoi"
	cont "passare."

	para "Parla con il mio"
	line "collega al banco"
	para "per il check-in e"
	line "l'imbarco."
	done

SoutherlyAirport_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 4
	warp_def $7, $7, 6, SOUTHERLY_CITY
	warp_def $7, $8, 6, SOUTHERLY_CITY
	warp_def $0, $7, 1, SOUTHERLY_MAGNET_TRAIN
	warp_def $0, $8, 2, SOUTHERLY_MAGNET_TRAIN

	;xy triggers
	db 0

	;signposts
	db 3
	signpost  0,  9, SIGNPOST_JUMPSTD, magnettrainsign
	signpost  2,  4, SIGNPOST_LOAD, SoutherlyCityAirportCheckInSign
	signpost  2, 14, SIGNPOST_LOAD, SoutherlyCityAirportWarningSign

	;people-events
	db 5
	person_event SPRITE_YOUNGSTER,  6, 13, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyAirportNPC1, -1
	person_event SPRITE_GRAMPS,  4, 11, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, SoutherlyAirportNPC2, -1
	person_event SPRITE_GENTLEMAN,  4,  7, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyAirportNPC3, -1
	person_event SPRITE_OFFICER,  6,  2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, SoutherlyAirportPilot, -1
	person_event SPRITE_OFFICER,  3,  3, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, SoutherlyCityAirportGuard, -1
