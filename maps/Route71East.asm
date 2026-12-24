Route71East_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route71EastBattleTowerSign:
	ctxt "Torre Lotta"
	done

Route71East_Trainer_1:
	trainer EVENT_ROUTE_71_EAST_TRAINER_1, JUGGLER, 3, .before_battle_text, .battle_won_text

	ctxt "Per fare questi"
	line "numeri ci vuole"
	cont "pratica!"

	para "Giocolieri non si"
	line "nasce."
	done

.before_battle_text
	ctxt "È l'ora del mio"
	line "nuovo numero di"
	cont "giocoleria!"
	done

.battle_won_text
	ctxt "Non ti è"
	line "piaciuto?"
	done

Route71East_Trainer_2:
	trainer EVENT_ROUTE_71_EAST_TRAINER_2, FIREBREATHER, 8, .before_battle_text, .battle_won_text

	ctxt "In zone diverse si"
	line "scavano strumenti"
	cont "diversi!"

	para "Per esempio: vuoi"
	line "una Pietrafocaia?"
	para "Scava in fondo"
	line "alle Caverne"
	cont "Firelight!"
	done

.before_battle_text
	ctxt "Conosco un piccolo"
	line "segreto per"
	cont "scavare bene."

	para "Battimi e lo"
	line "saprai!"
	done

.battle_won_text
	ctxt "E va bene, vuoi"
	line "saperlo?"
	done

Route71East_Trainer_3:
	trainer EVENT_ROUTE_71_EAST_TRAINER_3, FIREBREATHER, 7, .before_battle_text, .battle_won_text

	ctxt "Andando a est"
	line "arrivi alle"
	cont "Caverne Firelight."

	para "È lì che ho preso"
	line "i miei #mon!"
	done

.before_battle_text
	ctxt "Ora sciolgo io"
	line "questo gelo."
	done

.battle_won_text
	ctxt "Beh, non è andata"
	line "come speravo."
	done

Route71East_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 25, 2, 8, CLATHRITE_1F
	warp_def 25, 26, 3, PHACELIA_WEST_EXIT
	warp_def 13, 24, 1, BATTLE_TOWER_ENTRANCE

.CoordEvents: db 0

.BGEvents: db 1
	signpost 22, 20, SIGNPOST_LOAD, Route71EastBattleTowerSign

.ObjectEvents: db 3
	person_event SPRITE_JUGGLER, 21, 20, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, Route71East_Trainer_1, -1
	person_event SPRITE_FIREBREATHER, 26, 27, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, Route71East_Trainer_2, -1
	person_event SPRITE_FIREBREATHER, 25, 13, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route71East_Trainer_3, -1
