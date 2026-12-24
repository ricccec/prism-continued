Route82_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route82HiddenItem:
	dw EVENT_ROUTE_82_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route82DirectionsSign:
	ctxt "<LEFT> Torenia City"
	next "<RIGHT> Moli di Acania"
	done

Route82IslandSign:
	signpostheader 5
	done

Route82_Trainer_1:
	trainer EVENT_ROUTE_82_TRAINER_1, FISHER, 12, .before_battle_text, .battle_won_text

	ctxt "-sigh- Non mi"
	line "stupirebbe se i"
	para "Relicanth stessero"
	line "sparendo."

	para "Pare che qualcuno"
	line "ora scarichi"
	para "veleni dritti"
	line "nell'oceano."
	done

.before_battle_text
	ctxt "Mi prenderò un bel"
	line "Relicanth!"
	done

.battle_won_text
	ctxt "Mannaggia!"
	done

Route82_Trainer_2:
	trainer EVENT_ROUTE_82_TRAINER_2, FISHER, 13, .before_battle_text, .battle_won_text

	ctxt "Pescavo in groppa"
	line "al mio #mon,"
	para "finché lui non ne"
	line "ha più potuto."

	para "Ora pesco dai"
	line "moli, invece."
	done

.before_battle_text
	ctxt "Credo che i pesci"
	line "#mon più rari"
	para "si nascondano"
	line "sotto questi moli."
	done

.battle_won_text
	ctxt "No, no, no!"
	done

Route82_Trainer_3:
	trainer EVENT_ROUTE_82_TRAINER_3, COOLTRAINERF, 3, .before_battle_text, .battle_won_text

	ctxt "Vedere gente con"
	line "#mon forti mi"
	para "entusiasma"
	line "sempre."

	para "Non capita tutti i"
	line "giorni di trovare"
	para "chi sa darmi"
	line "filo da torcere."
	done

.before_battle_text
	ctxt "Ehi, hai l'aria"
	line "tosta!"

	para "Mi mostri i tuoi"
	line "#mon, ti va?"
	done

.battle_won_text
	ctxt "Che divertimento!"
	done

Route82_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 5
	warp_def $a, $4, 3, ROUTE_82_GATE
	warp_def $b, $4, 4, ROUTE_82_GATE
	warp_def $3, $1c, 1, ROUTE_82_MONKEY
	warp_def $d, $2a, 1, ROUTE_82_CAVE
	warp_def $b, $30, 2, ROUTE_82_CAVE

	;xy triggers
	db 0

	;signposts
	db 3
	signpost  9,  5, SIGNPOST_LOAD, Route82DirectionsSign
	signpost  6, 34, SIGNPOST_ITEM, Route82HiddenItem
	signpost  9,  7, SIGNPOST_LOAD, Route82IslandSign

	;people-events
	db 6
	person_event SPRITE_FISHER, 14, 17, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, Route82_Trainer_1, -1
	person_event SPRITE_FISHER,  6, 45, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, Route82_Trainer_2, -1
	person_event SPRITE_COOLTRAINER_F, 15, 30, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, Route82_Trainer_3, -1
	person_event SPRITE_FRUIT_TREE, 14, 50, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_FRUITTREE, 0, PERSIM_TREE_1, -1
	person_event SPRITE_POKE_BALL,  6, 50, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, SILK_SCARF, EVENT_ROUTE_82_ITEM_SILK_SCARF
	person_event SPRITE_POKE_BALL,  5,  9, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, THUNDERSTONE, EVENT_ROUTE_82_ITEM_THUNDERSTONE
