OwsauriCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_OWSAURI_CITY
	return

OwsauriCityStatExpAnalyzerSign:
	ctxt "Analisi #mon"
	done

OwsauriCityNameRaterSign:
	ctxt "Esperto di nomi"
	done

OwsauriCityGymSign:
	ctxt "Palestra #mon"
	next "Capo: Lily"
	nl   ""
	next "L'Allenatrice del"
	next "freddo gelido!"
	done

OwsauriCityNPC1:
	ctxt "Tutti quei condi-"
	line "zionatori in"
	para "Palestra hanno"
	line "costretto a rifare"
	para "la Centrale"
	line "locale."

	para "I #mon di"
	line "Ghiaccio lì"
	para "dentro staranno"
	line "comodi, immagino."
	done

OwsauriCityNPC2:
	ctxt "Sto solo curando"
	line "il giardino<...>"

	para "Questi fiori"
	line "vengono da"
	cont "Johto!"
	done

OwsauriCityNPC3:
	ctxt "Hanno aggiunto"
	line "tanti nuovi giochi"
	cont "alla Sala Giochi."

	para "Mi ero stancato"
	line "delle sole"
	cont "slot."
	done

OwsauriCityNPC4:
	ctxt "Quando il terre-"
	line "moto colpì"
	para "Fiordoropoli un"
	line "paio di anni fa,"
	para "e dovettero rico-"
	line "struire alcuni"
	para "edifici, parecchia"
	line "gente si trasferì"
	cont "qui."

	para "Dopo i lavori"
	line "alcuni sono tor-"
	para "nati, altri sono"
	line "rimasti qui."

	para "Io accolgo sempre"
	line "la diversità!"
	done

OwsauriCity_MapEventHeader:: db 0, 0

.Warps: db 7
	warp_def 21, 3, 1, OWSAURI_NAMERATER
	warp_def 23, 17, 1, OWSAURI_MART
	warp_def 23, 33, 1, OWSAURI_POKECENTER
	warp_def 31, 32, 1, OWSAURI_GYM
	warp_def 9, 12, 1, OWSAURI_STATEXP
	warp_def 23, 9, 1, OWSAURI_HOUSE
	warp_def 23, 21, 1, OWSAURI_GAME_CORNER

.CoordEvents: db 0

.BGEvents: db 3
	signpost 11, 13, SIGNPOST_LOAD, OwsauriCityStatExpAnalyzerSign
	signpost 23, 5, SIGNPOST_LOAD, OwsauriCityNameRaterSign
	signpost 33, 33, SIGNPOST_LOAD, OwsauriCityGymSign

.ObjectEvents: db 5
	person_event SPRITE_LASS, 26, 32, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, OwsauriCityNPC1, -1
	person_event SPRITE_KIMONO_GIRL, 18, 6, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, OwsauriCityNPC2, -1
	person_event SPRITE_FISHER, 15, 19, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, OwsauriCityNPC3, -1
	person_event SPRITE_SUPER_NERD, 12, 5, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, OwsauriCityNPC4, -1
	person_event SPRITE_FRUIT_TREE, 16, 31, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_FRUITTREE, 0, BLUE_APRICORN_TREE_1, -1
