Route61_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route61Sign:
	ctxt "Lago Yuva Mila"
	next "La via per molte"
	next "città!"
	done

Route61MagnetTrainSign:
	signpostheader 8
	done

Route61_Trainer_1:
	trainer EVENT_ROUTE_61_TRAINER_1, FISHER, 8, .before_battle_text, .battle_won_text

	ctxt "Qui i pesci"
	line "abboccano sempre."
	done

.before_battle_text
	ctxt "Questo è il mio"
	line "angolo di pesca"
	cont "segreto."
	done

.battle_won_text
	ctxt "Non dirlo a"
	line "nessuno!"
	done

Route61_Trainer_2:
	trainer EVENT_ROUTE_61_TRAINER_2, FISHER, 9, .before_battle_text, .battle_won_text

	ctxt "Forse dovrei"
	line "lasciarli"
	para "penzolare un po'"
	line "all'amo prima di"
	para "decidere se"
	line "portarli in città"
	cont "con me."
	done

.before_battle_text
	ctxt "Ho un amo che è"
	line "super."
	done

.battle_won_text
	ctxt "È così che ho"
	line "preso questi"
	cont "#mon!"
	done

Route61_Trainer_3:
	trainer EVENT_ROUTE_61_TRAINER_3, FISHER, 10, .before_battle_text, .battle_won_text

	ctxt "Sarebbe una buona"
	line "idea dormire coi"
	cont "pesci."

	para "Sbagliato anche"
	line "questo?"
	done

.before_battle_text
	ctxt "Abboccato: amo,"
	line "lenza e piombo!"
	done

.battle_won_text
	ctxt "Che c'è, il modo"
	line "di dire qui non"
	cont "vale?"
	done

Route61_MapEventHeader:: db 0, 0

.Warps: db 5
	warp_def 33, 13, 1, ROUTE_61_HOUSE2
	warp_def 31, 6, 2, ROUTE_61_GATE_SOUTH
	warp_def 65, 8, 1, ROUTE_61_GATE_NORTH
	warp_def 29, 13, 1, ROUTE_61_HOUSE
	warp_def 65, 9, 1, ROUTE_61_GATE_NORTH

.CoordEvents: db 0

.BGEvents: db 2
	signpost 55, 13, SIGNPOST_LOAD, Route61Sign
	signpost 60,  9, SIGNPOST_LOAD, Route61MagnetTrainSign

.ObjectEvents: db 5
	person_event SPRITE_FISHER, 97, 6, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 8, Route61_Trainer_1, -1
	person_event SPRITE_FISHER, 49, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, Route61_Trainer_2, -1
	person_event SPRITE_FISHER, 37, 7, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, Route61_Trainer_3, -1
	person_event SPRITE_POKE_BALL, 103, 8, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_KEY, EVENT_ROUTE_61_ITEM_CAGE_KEY
	person_event SPRITE_FRUIT_TREE, 57, 12, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, WHITE_APRICORN_TREE_1, -1
