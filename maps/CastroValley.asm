CastroValley_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag:
	setflag ENGINE_FLYPOINT_CASTRO_VALLEY
	return

CastroValley_GoldToken:
	dw EVENT_CASTRO_VALLEY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

CastroValleyTownSign:
	ctxt "La piccola e"
	next "nobile città"
	next "di porto"
	done

CastroValleyForestSign:
	ctxt "Ingresso di"
	next "Castro Forest"
	done

CastroValleyGymSign:
	ctxt "Palestra #mon"
	next "Capopalestra Koji"
	nl   ""
	next "L'Allenatore"
	next "duro e brutale!"
	done

CastroValleyUnderConstructionSign:
	ctxt "Lavori"
	next "in corso"
	done

CastroValleyNPC1:
	ctxt "Ho preso un"
	line "Relicanth!"

	para "Che fortuna!"
	done

CastroValleyNPC2:
	ctxt "Nella Castro"
	line "Forest ci sono"
	cont "due saggi."

	para "Chissà cosa"
	line "combinano."
	done

CastroValleyNPC3:
	ctxt "Koji adora le"
	line "arti marziali!"

	para "È fantastico!"
	done

CastroValleyNPC4:
	ctxt "Pare che il"
	line "maniero diventerà"
	para "un complesso di"
	line "appartamenti."

	para "Spero che"
	line "l'affitto sia"
	cont "basso."
	done

CastroValleyNPC5:
	ctxt "Come valle non è"
	line "un granché."
	done

CastroValley_MapEventHeader:: db 0, 0

.Warps
	db 9
	warp_def $1b, $16, 1, CASTRO_GYM
	warp_def $1b, $1c, 1, CASTRO_MANSION
	warp_def $5, $1d, 1, CASTRO_MART
	warp_def $1d, $4, 2, CASTRO_GATE
	warp_def $f, $15, 1, CASTRO_POKECENTER
	warp_def $1f, $12, 4, CASTRO_DOCK_PATH
	warp_def $1f, $13, 5, CASTRO_DOCK_PATH
	warp_def $f, $b, 1, CASTRO_SUPER_ROD
	warp_def $9, $7, 1, CASTRO_TYROGUE_TRADE

.CoordEvents
	db 0

.BGEvents
	db 5
	signpost 7, 21, SIGNPOST_LOAD, CastroValleyTownSign
	signpost 31, 5, SIGNPOST_LOAD, CastroValleyForestSign
	signpost 29, 23, SIGNPOST_LOAD, CastroValleyGymSign
	signpost 29, 31, SIGNPOST_LOAD, CastroValleyUnderConstructionSign
	signpost 17, 26, SIGNPOST_ITEM, CastroValley_GoldToken

.ObjectEvents
	db 5
	person_event SPRITE_FISHING_GURU, 19, 23, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, CastroValleyNPC1, -1
	person_event SPRITE_SAGE, 28, 8, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, CastroValleyNPC2, -1
	person_event SPRITE_YOUNGSTER, 8, 20, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, CastroValleyNPC3, -1
	person_event SPRITE_POKEFAN_F, 16, 15, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, CastroValleyNPC4, -1
	person_event SPRITE_ROCKER, 6, 8, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, CastroValleyNPC5, -1
