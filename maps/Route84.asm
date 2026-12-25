Route84_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route84HiddenItem:
	dw EVENT_ROUTE_84_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route84DirectionsSign:
	ctxt "<LEFT> Phlox Town"
	next "<RIGHT> Tunnel"
	nl   "  Clathrite"
	done

Route84_Trainer_1:
	trainer EVENT_ROUTE_84_TRAINER_1, COOLTRAINERM, 9, .before_battle_text, .battle_won_text

	ctxt "Nemmeno un po'"
	line "di sorpresa?"
	done

.before_battle_text
	ctxt "Imboscata in"
	line "piena regola!"

	para "Tira per"
	line "l'iniziativa!"
	done

.battle_won_text
	ctxt "Uffa, non sai"
	line "stare al gioco<...>"
	cont "Che noia."
	done

Route84_Trainer_2:
	trainer EVENT_ROUTE_84_TRAINER_2, SKIER, 1, .before_battle_text, .battle_won_text

	ctxt "A volte mi piace"
	line "sciare sulla neve"
	cont "coi miei #mon!"

	para "Bello, eh?"
	done

.before_battle_text
	ctxt "Che bel percorso a"
	line "ostacoli per chi"
	para "sa sciare bene"
	line "come me!"
	done

.battle_won_text
	ctxt "Accidenti."
	done

Route84_Trainer_3:
	trainer EVENT_ROUTE_84_TRAINER_3, SKIER, 2, .before_battle_text, .battle_won_text

	ctxt "Si dice che la"
	line "strana geografia"
	para "della regione sia"
	line "opera di #mon"
	cont "antichi e"
	cont "leggendari."

	para "L'hanno resa il"
	line "posto perfetto"
	cont "per sciare!"
	done

.before_battle_text
	ctxt "Questa regione ha"
	line "una geografia"
	cont "ben strana<...>"
	done

.battle_won_text
	ctxt "Non che mi"
	line "lamenti!"
	done

Route84_Trainer_4:
	trainer EVENT_ROUTE_84_TRAINER_4, HIKER, 13, .before_battle_text, .battle_won_text

	ctxt "Non mi serve"
	line "neanche la"
	cont "bussola, ahahah!"
	done

.before_battle_text
	ctxt "Quel tunnel non è"
	line "stato un problema."

	para "Basta tenere ben"
	line "d'occhio dove si"
	cont "sta andando!"
	done

.battle_won_text
	ctxt "Un momento."
	done

Route84_MapEventHeader:: db 0, 0

.Warps: db 2
	warp_def 7, 63, 5, CLATHRITE_1F
	warp_def 5, 7, 1, PHLOX_ENTRY

.CoordEvents: db 0

.BGEvents: db 2
	signpost 5, 42, SIGNPOST_ITEM, Route84HiddenItem
	signpost 9, 24, SIGNPOST_LOAD, Route84DirectionsSign

.ObjectEvents: db 6
	person_event SPRITE_COOLTRAINER_M, 8, 25, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route84_Trainer_1, -1
	person_event SPRITE_BUENA, 11, 35, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route84_Trainer_2, -1
	person_event SPRITE_BUENA, 10, 18, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route84_Trainer_3, -1
	person_event SPRITE_HIKER, 7, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8, PERSONTYPE_GENERICTRAINER, 4, Route84_Trainer_4, -1
	person_event SPRITE_FRUIT_TREE, 17, 29, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_FRUITTREE, 0, LUM_TREE_1, -1
	person_event SPRITE_POKE_BALL, 14, 51, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, NEVERMELTICE, EVENT_ROUTE_84_ITEM_NEVERMELTICE
