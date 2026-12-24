GravelTown_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_GRAVEL_TOWN
	setevent EVENT_RIJON_SECOND_PART
	return

GravelTown_GoldToken:
	dw EVENT_GRAVEL_TOWN_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

GravelTown_LabSign:
	ctxt "Laboratorio del"
	next "Prof. Tim"
	done

GravelTown_TownSign:
	ctxt "Un tranquillo"
	next "paese di montagna."
	done

GravelTown_CaveSign:
	ctxt "Ingresso della"
	next "Grotta Merson"
	done

GravelTownNPC1:
	ctxt "L'aria frizzante"
	line "di montagna mi fa"
	cont "sentire vivo!"
	done

GravelTownNPC2:
	ctxt "Qualcuno ha"
	line "piantato questi"
	para "fiori in mezzo"
	line "al sentiero."

	para "Anche se tutti ci"
	line "camminano sopra,"
	para "restano belli"
	line "senza spiegazione."
	done

GravelTownNPC3:
	ctxt "Il professore di"
	line "quel laboratorio"
	para "è via per"
	line "lavoro."

	para "Dev'essere un"
	line "lavoro solitario,"
	cont "il suo."

	para "Ma sai, non è"
	line "detto che lo sia."

	para "Hai mai sentito"
	line "di Phillip Ilk?"

	para "È cresciuto qui e"
	line "ha sposato una"
	para "professoressa di"
	line "una regione"
	cont "lontana."

	para "E poi cucina una"
	line "torta di"
	para "Baccapesca"
	line "squisita!"

	para "Vedi? Nemmeno i"
	line "professori devono"
	para "essere soli per"
	line "forza."
	done

GravelTown_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $23, $d, 2, MERSON_CAVE_B2F
	warp_def $1b, $9, 1, GRAVEL_MART
	warp_def $b, $c, 1, JENS_LAB

.CoordEvents
	db 0

.BGEvents
	db 4
	signpost 13, 13, SIGNPOST_LOAD, GravelTown_LabSign
	signpost 9, 3, SIGNPOST_LOAD, GravelTown_TownSign
	signpost 35, 11, SIGNPOST_LOAD, GravelTown_CaveSign
	signpost 1, 6, SIGNPOST_ITEM, GravelTown_GoldToken

.ObjectEvents
	db 3
	person_event SPRITE_COOLTRAINER_M, 12, 4, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, GravelTownNPC1, -1
	person_event SPRITE_YOUNGSTER, 28, 15, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, GravelTownNPC2, -1
	person_event SPRITE_FISHING_GURU,  6,  9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, GravelTownNPC3, -1
