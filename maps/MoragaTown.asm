MoragaTown_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_MORAGA_TOWN
	return

MoragaTown_GoldToken:
	dw EVENT_MORAGA_TOWN_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

MoragaTownGymSign:
	ctxt "Palestra #mon"
	next "Capopalestra:"
	next "Lois"
	nl   ""
	next "L'armoniosa"
	next "Allenatrice Erba!"
	done

MoragaTownTownSign:
	ctxt "Non proprio una"
	next "vera città"
	done

MoragaTownClosedSign:
	ctxt "Chiuso per"
	next "ristrutturazione."
	done

MoragaTownNPC1:
	ctxt "Chi è che pianta i"
	line "fiori proprio"
	para "davanti"
	line "all'ingresso?"

	para "Vengono sempre"
	line "calpestati!"
	done

MoragaTownNPC2:
	ctxt "Pare che in questo"
	line "palazzo apriranno"
	cont "un museo."

	para "Un po' di cultura"
	line "non guasta."
	done

MoragaTownNPC3:
	ctxt "In questi vicoli"
	line "si formano muri"
	cont "di gente."

	para "Farli spostare è"
	line "più dura che"
	para "svegliare uno"
	line "Snorlax."
	done

MoragaTownNPC4:
	ctxt "Perché a un"
	line "vecchio non fanno"
	para "visitare la"
	line "Palestra? Mah!"
	done

MoragaTown_MapEventHeader:: db 0, 0

.Warps
	db 8
	warp_def $21, $2b, 2, MORAGA_GATE_UNDERGROUND
	warp_def $15, $3, 1, MORAGA_MART
	warp_def $3, $5, 1, MORAGA_TM_MACHINE
	warp_def $5, $1e, 1, MORAGA_GYM
	warp_def $f, $9, 1, MORAGA_HOUSE
	warp_def $7, $27, 1, MORAGA_POKECENTER
	warp_def $1d, $5, 1, MORAGA_DINER
	warp_def $13, $28, 3, SILK_TUNNEL_1F

.CoordEvents
	db 0

.BGEvents
	db 4
	signpost 7, 29, SIGNPOST_LOAD, MoragaTownGymSign
	signpost 29, 25, SIGNPOST_LOAD, MoragaTownTownSign
	signpost 27, 33, SIGNPOST_LOAD, MoragaTownClosedSign
	signpost 6, 10, SIGNPOST_ITEM, MoragaTown_GoldToken

.ObjectEvents
	db 5
	person_event SPRITE_POKE_BALL, 12, 12, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, KINGS_ROCK, EVENT_MORAGA_TOWN_ITEM_KINGS_ROCK
	person_event SPRITE_TEACHER, 22, 40, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, MoragaTownNPC1, -1
	person_event SPRITE_POKEFAN_F, 28, 20, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MoragaTownNPC2, -1
	person_event SPRITE_COOLTRAINER_M, 11, 5, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MoragaTownNPC3, -1
	person_event SPRITE_SAGE, 6, 27, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MoragaTownNPC4, -1
