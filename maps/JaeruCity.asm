JaeruCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_JAERU_CITY
	return

JaeruCity_GoldToken:
	dw EVENT_JAERU_CITY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

JaeruCityCitySign:
	ctxt "La città dal nome"
	next "impronunciabile"
	done

JaeruCityGymSign:
	ctxt "Palestra #mon"
	next "Capo: Sparky"
	nl   ""
	next "L'Allenatore che"
	next "folgora tutti!"
	done

JaeruCityNPC1:
	ctxt "Sparky ha perso"
	line "lo smalto; va' a"
	cont "vedere di persona."
	done

JaeruCityNPC2:
	ctxt "Qui vendono una"
	line "delle birre"
	cont "migliori!"
	done

JaeruCityNPC3:
	ctxt "Andando a nord"
	line "arriverai alla"
	cont "Lega di Rijon."
	done

JaeruCity_MapEventHeader:: db 0, 0

.Warps
	db 6
	warp_def $5, $20, 4, JAERU_GATE
	warp_def $19, $4, 4, ROUTE_60_GATE
	warp_def $1f, $1e, 1, JAERU_GYM
	warp_def $1b, $f, 1, JAERU_POKECENTER
	warp_def $1b, $15, 1, JAERU_MART
	warp_def $1d, $7, 1, JAERU_GOLD_TOKEN_VENDOR

.CoordEvents
	db 0

.BGEvents
	db 3
	signpost 23, 27, SIGNPOST_LOAD, JaeruCityCitySign
	signpost 31, 27, SIGNPOST_LOAD, JaeruCityGymSign
	signpost 16, 15, SIGNPOST_ITEM, JaeruCity_GoldToken

.ObjectEvents
	db 3
	person_event SPRITE_YOUNGSTER, 26, 28, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, JaeruCityNPC1, -1
	person_event SPRITE_BURGLAR, 30, 21, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, JaeruCityNPC2, -1
	person_event SPRITE_LASS, 25, 10, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, JaeruCityNPC3, -1
