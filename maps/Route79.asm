Route79_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route79HiddenItem:
	dw EVENT_ROUTE_79_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route79_Trainer_1:
	trainer EVENT_ROUTE_79_TRAINER_1, COOLTRAINERM, 8, .before_battle_text, .battle_won_text

	ctxt "Molti dei #mon"
	line "rinchiusi hanno"
	para "subìto abusi dai"
	line "loro Allenatori."

	para "Mi fanno pena, ma"
	line "ha senso tenerli"
	para "rinchiusi: così"
	line "non faranno male"
	para "a nessun"
	line "altro."
	done

.before_battle_text
	ctxt "Visitare la"
	line "prigione: che"
	cont "esperienza!"

	para "Che brivido vedere"
	line "tutti quei #mon"
	cont "ostili."
	done

.battle_won_text
	ctxt "<...>Dovrei imparare"
	line "dai #mon della"
	cont "prigione."
	done

Route79_Trainer_2:
	trainer EVENT_ROUTE_79_TRAINER_2, BIRD_KEEPER, 6, .before_battle_text, .battle_won_text

	ctxt "Puoi dire che sono"
	line "un uccel di"
	cont "galera."

	para "<...>"

	para "Ridi, prima che mi"
	line "arrabbi."
	done

.before_battle_text
	ctxt "Sono appena evaso"
	line "dalla prigione."

	para "Cosa ho fatto per"
	line "finirci dentro?"

	para "Non sono affari"
	line "tuoi."
	done

.battle_won_text
	ctxt "I miei #mon si"
	line "sono arrugginiti."

	para "In prigione le"
	line "lotte di solito"
	cont "sono vietate."
	done

Route79_Trainer_3:
	trainer EVENT_ROUTE_79_TRAINER_3, POKEFANM, 4, .before_battle_text, .battle_won_text

	ctxt "Unisciti al mio"
	line "club di Ponyta!"

	para "Siamo tutti"
	line "gentilissimi."
	done

.before_battle_text
	ctxt "Yooo, fratello!"

	para "Sono il più gran"
	line "fan di Ponyta!"
	done

.battle_won_text
	ctxt "Gli altri fan di"
	line "Ponyta me la"
	cont "faranno pagare!"
	done

Route79_Trainer_4:
	trainer EVENT_ROUTE_79_TRAINER_4, COOLTRAINERM, 7, .before_battle_text, .battle_won_text

	ctxt "Comprare Proteine"
	line "contraffatte non è"
	para "stata una grande"
	line "idea<...>"
	done

.before_battle_text
	ctxt "Ho appena dato un"
	line "sacco di Proteine"
	cont "ai miei #mon."

	para "Ora ti faranno"
	line "fuori senza"
	cont "problemi!"
	done

.battle_won_text
	ctxt "Ehi, perché le"
	line "Proteine non hanno"
	cont "funzionato?"
	done

Route79_MapEventHeader:: db 0, 0

.Warps: db 2
	warp_def 13, 2, 2, ROUTE_78_EAST_EXIT
	warp_def 3, 32, 3, SAXIFRAGE_EXITS

.CoordEvents: db 0

.BGEvents: db 1
	signpost 16, 27, SIGNPOST_ITEM, Route79HiddenItem

.ObjectEvents: db 5
	person_event SPRITE_COOLTRAINER_M, 5, 29, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, Route79_Trainer_1, -1
	person_event SPRITE_BIRDKEEPER, 8, 23, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 8, PERSONTYPE_GENERICTRAINER, 1, Route79_Trainer_2, -1
	person_event SPRITE_POKEFAN_M, 12, 10, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, Route79_Trainer_3, -1
	person_event SPRITE_COOLTRAINER_M, 12, 20, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 8, PERSONTYPE_GENERICTRAINER, 4, Route79_Trainer_4, -1
	person_event SPRITE_POKE_BALL, 2, 7, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, WATER_RING, EVENT_ROUTE_79_ITEM_WATER_RING
