BotanCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_BOTAN_CITY
	return

BotanCity_GoldToken:
	dw EVENT_BOTAN_CITY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

BotanCityCitySign:
	ctxt "La città della"
	next "nostalgia"
	done

BotanCityMagnetTrainSign:
	signpostheader 8
	done

BotanCityNPC1:
	ctxt "I fantasmi a nord"
	line "continuano a fare"
	para "brutti scherzi"
	line "alla gente."

	para "Un po' di buone"
	line "maniere, no?"
	done

BotanCityNPC2:
	ctxt "Spero per te che"
	line "tu non venga da"
	cont "Naljo."
	done

BotanCityNPC3:
	ctxt "Qui i Centri"
	line "#mon sono"
	cont "vietati<...>"

	para "È convinzione"
	line "diffusa che<...>"

	para "<...><``>loro<''><...>"

	para "non vogliano che i"
	line "#mon vengano"
	cont "curati così."
	done

BotanCityNPC4:
	ctxt "Siamo l'unica"
	line "città che coltiva"
	cont "ancora i campi."
	done

BotanCityNPC5:
	ctxt "Ho lavorato alla"
	line "costruzione di"
	cont "<``>quell'<''>edificio."

	para "Ora me ne pento."
	done

BotanCityNPC6:
	ctxt "Di nuovo in"
	line "quarantena."

	para "Sigh<...>"
	done

BotanCityNPC7:
	ctxt "Ti prego, non dire"
	line "a nessuno di"
	cont "questo posto."
	done

BotanCityNPC8:
	ctxt "Questa dev'essere"
	line "la città più"
	cont "strana di Rijon."

	para "Nessun'altra città"
	line "ha a che fare con"
	para "le sorprese che"
	line "capitano a noi."
	done

BotanCity_MapEventHeader:: db 0, 0

.Warps
	db 8
	warp_def  5, 17, 1, BOTAN_HOUSE
	warp_def  9,  8, 4, ROUTE_59_GATE
	warp_def 17, 21, 1, BOTAN_MART
	warp_def 13, 38, 1, BOTAN_PACHISI
	warp_def 19, 39, 1, BOTAN_POKECENTER
	warp_def  3, 24, 3, HAUNTED_FOREST_GATE
	warp_def 23,  8, 1, BOTAN_MAGNET_TRAIN
	warp_def 23,  9, 2, BOTAN_MAGNET_TRAIN

.CoordEvents
	db 0

.BGEvents
	db 5
	signpost 11, 27, SIGNPOST_LOAD, BotanCityCitySign
	signpost 23,  7, SIGNPOST_JUMPSTD, magnettrainsign
	signpost  8, 20, SIGNPOST_ITEM, BotanCity_GoldToken
	signpost 11, 19, SIGNPOST_JUMPSTD, qrcode, QR_BOTAN
	signpost 21, 23, SIGNPOST_LOAD, BotanCityMagnetTrainSign

.ObjectEvents
	db 8
	person_event SPRITE_POKEFAN_F, 18, 25, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, BotanCityNPC1, -1
	person_event SPRITE_FISHING_GURU, 29, 13, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, BotanCityNPC2, -1
	person_event SPRITE_ROCKER, 12, 25, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, BotanCityNPC3, -1
	person_event SPRITE_POKEFAN_F, 11, 12, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, BotanCityNPC4, -1
	person_event SPRITE_FISHER, 12, 29, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, BotanCityNPC5, -1
	person_event SPRITE_YOUNGSTER, 26,  5, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, BotanCityNPC6, -1
	person_event SPRITE_YOUNGSTER, 21, 37, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, BotanCityNPC7, -1
	person_event SPRITE_SAGE,  8, 17, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, BotanCityNPC8, -1
