EagulouCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag:
	setflag ENGINE_FLYPOINT_EAGULOU_CITY
	return

EagulouCity_GoldToken:
	dw EVENT_EAGULOU_CITY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

EagulouCityParkDirectionsSign:
	ctxt "<UP> Parco Eagulou"
	done

EagulouCityCitySign:
	ctxt "Autoproclamata"
	next "sottovalutata"
	done

EagulouCityExpansionSign:
	ctxt "Progetto di"
	next "ampliamento"
	nl   ""
	next "Attualmente in"
	next "costruzione."
	done

EagulouCityHousePlotSign:
	ctxt "VENDESI"
	nl   ""
	next "Lotto fronte mare."
	next "Per chi ama"
	next "l'acqua!"
	done

EagulouCity_NPC_1:
	ctxt "Speriamo che"
	line "questo progetto"
	para "edilizio attiri"
	line "nuova gente in"
	cont "città."

	para "Se ne sono andati"
	line "tutti quando hanno"
	para "costruito la"
	line "prigione<...>"
	done

EagulouCity_NPC_2:
	ctxt "Cerco di vendere"
	line "questo bel lotto,"
	para "ma nessuno sembra"
	line "volerlo<...>"

	para "Conosci qualcuno"
	line "a cui piacerebbe"
	cont "vivere sul mare?"

	para "<...>"

	para "<...>tsk, figurati"
	line "se lo sapessi."

	para "Smamma, moccioso."
	done

EagulouCity_NPC_3:
	ctxt "Hai mai visto la"
	line "Torre Lotta?"

	para "Spero di"
	line "costruirne una"
	cont "qui!"

	para "Ma mettere insieme"
	line "i soldi si sta"
	para "rivelando"
	line "complicato<...>"

	para "Forse potrei fare"
	line "una colletta su"
	cont "Internet!"

	para "<...>Nah, non"
	line "funzionerà mai."

	para "Sul web nessuno"
	line "ha un soldo<...>"
	done

EagulouCity_MapEventHeader:: db 0, 0

.Warps
	db 5
	warp_def  7, 46, 3, MT_BOULDER_B1F
	warp_def  5, 58, 1, EAGULOU_GYM_F1
	warp_def 13, 55, 1, EAGULOU_POKECENTER
	warp_def  7, 50, 3, EAGULOU_PARK_GATE
	warp_def 13, 45, 1, EAGULOU_MART

.CoordEvents
	db 0

.BGEvents
	db 5
	signpost  9, 51, SIGNPOST_LOAD, EagulouCityParkDirectionsSign
	signpost  7, 57, SIGNPOST_LOAD, EagulouCityCitySign
	signpost 16, 47, SIGNPOST_ITEM, EagulouCity_GoldToken
	signpost 13, 39, SIGNPOST_LOAD, EagulouCityExpansionSign
	signpost 19, 21, SIGNPOST_LOAD, EagulouCityHousePlotSign

.ObjectEvents
	db 4	; FIXME
	person_event SPRITE_OFFICER, 11, 33, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, EagulouCity_NPC_1, -1
	person_event SPRITE_GENTLEMAN, 19, 19, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, EagulouCity_NPC_2, -1
	person_event SPRITE_COOLTRAINER_M,  8, 11, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, EagulouCity_NPC_3, -1
