GoldenrodCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag:
	setflag ENGINE_FLYPOINT_GOLDENROD_CITY
	return

GoldenrodCity_GoldToken:
	dw EVENT_GOLDENROD_CITY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

GoldenrodCity_GymSign:
	ctxt "Palestra #mon"
	next "Capopalestra:"
	next "Whitney"
	nl   ""
	next "La ragazza"
	next "incredibilmente"
	next "carina!"
	done

GoldenrodCity_CitySign:
	ctxt "La città in festa"
	next "dal fascino"
	next "opulento"
	done

GoldenrodCity_CapeSign:
	ctxt "<LEFT> Capo di"
	next "  Fiordoropoli"
	done

GoldenrodCity_GameCornerSign:
	ctxt "Sala Giochi di"
	next "Fiordoropoli"
	nl   ""
	next "Il tuo parco"
	next "giochi!"
	done

GoldenrodCity_UndergroundSign:
	ctxt "Ingresso"
	next "sotterranei"
	done

GoldenrodCityNPC1:
	ctxt "Il Magnetotreno è"
	line "fantastico!"

	para "Scala montagne,"
	line "passa sotto"
	para "l'oceano e va"
	line "ovunque!"
	done

GoldenrodCityNPC2:
	ctxt "Che tristezza"
	line "quando il centro"
	para "commerciale è"
	line "stato distrutto."

	para "Però ne stanno"
	line "costruendo uno"
	cont "nuovo!"

	para "Il seminterrato"
	line "dovrebbe essere"
	para "intatto, ma non ci"
	line "scende nessuno da"
	cont "anni."
	done

GoldenrodCityNPC3:
	ctxt "Se il tuo #mon"
	line "è molto felice,"
	para "una donna gli"
	line "insegnerà una"
	cont "mossa speciale."

	para "Pochi #mon"
	line "possono impararla"
	para "salendo di livello"
	line "o con le MT!"
	done

GoldenrodCityNPC4:
	ctxt "Qui c'era una"
	line "Radiotorre."

	para "DJ Ben era il più"
	line "forte!"

	para "Pare che farà un"
	line "nuovo programma"
	para "quando ricostrui-"
	line "ranno la"
	cont "Radiotorre."

	para "Non vedo l'ora!"
	done

GoldenrodCityNPC5:
	ctxt "Ricordo quando il"
	line "Team Rocket cercò"
	para "di impadronirsi"
	line "della città."

	para "Un ragazzo di nome"
	line "Gold salvò tutti."
	done

GoldenrodCityNPC6:
	ctxt "Nemmeno un terre-"
	line "moto può fermarci."

	para "Qualunque cosa"
	line "accada, resteremo"
	para "sempre in piedi,"
	line "splendenti come"
	cont "l'oro."
	done

GoldenrodCityNPC7:
	ctxt "Dicono che molto"
	line "lontano un anello"
	para "speciale apra un"
	line "portale verso"
	para "un'altra"
	line "dimensione."

	para "Sarebbe proprio"
	line "interessante da"
	cont "visitare!"
	done

GoldenrodCityGuard:
	ctxt "Spiacente: puoi"
	line "passare solo se"
	para "vieni da"
	line "Johto."

	para "Abbiamo rafforzato"
	line "la sicurezza:"
	para "si dice che qui si"
	line "nasconda un crimi-"
	para "nale di una"
	line "regione lontana."
	done

GoldenrodCity_MapEventHeader:: db 0, 0

.Warps
	db 14
	warp_def $7, $8, 1, GOLDENROD_GYM
	warp_def $17, $17, 1, GOLDENROD_MART
	warp_def $17, $f, 1, GOLDENROD_POKECENTER
	warp_def $5, $21, 1, GOLDENROD_BILL
	warp_def $d, $9, 1, GOLDENROD_MAGNET_TRAIN
	warp_def $d, $a, 2, GOLDENROD_MAGNET_TRAIN
	warp_def $10, $4, 3, GOLDENROD_CAPE_GATE
	warp_def $11, $4, 4, GOLDENROD_CAPE_GATE
	warp_def $17, $1f, 1, GOLDENROD_HAPPINESS_MOVE_TEACHER
	warp_def $23, $9, 9, SAXIFRAGE_POKECENTER
	warp_def $23, $18, 1, GOLDENROD_MAGNET_TRAIN
	warp_def $17, $7, 1, GOLDENROD_GAME_CORNER
	warp_def $5, $d, 1, GOLDENROD_UNDERGROUND_ENTRY_A
	warp_def $1d, $b, 1, GOLDENROD_UNDERGROUND_ENTRY_B

.CoordEvents
	db 0

.BGEvents
	db 9
	signpost 13, 11, SIGNPOST_JUMPSTD, magnettrainsign
	signpost 26, 26, SIGNPOST_JUMPSTD, qrcode, QR_GOLDENROD
	signpost 10, 33, SIGNPOST_ITEM, GoldenrodCity_GoldToken
	signpost 8, 10, SIGNPOST_LOAD, GoldenrodCity_GymSign
	signpost 18, 22, SIGNPOST_LOAD, GoldenrodCity_CitySign
	signpost 18, 6, SIGNPOST_LOAD, GoldenrodCity_CapeSign
	signpost 24, 6, SIGNPOST_LOAD, GoldenrodCity_GameCornerSign
	signpost 6, 14, SIGNPOST_LOAD, GoldenrodCity_UndergroundSign
	signpost 30, 12, SIGNPOST_LOAD, GoldenrodCity_UndergroundSign

.ObjectEvents
	db 8
	person_event SPRITE_POKEFAN_M, 10, 34, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC1, -1
	person_event SPRITE_YOUNGSTER, 16, 12, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC2, -1
	person_event SPRITE_COOLTRAINER_F, 18, 29, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC3, -1
	person_event SPRITE_COOLTRAINER_F, 26, 9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC4, -1
	person_event SPRITE_YOUNGSTER, 28, 27, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC5, -1
	person_event SPRITE_LASS, 8, 18, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC6, -1
	person_event SPRITE_GRAMPS, 25, 19, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodCityNPC7, -1
	person_event SPRITE_OFFICER, 4, 19, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, GoldenrodCityGuard, -1
