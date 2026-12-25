Route72_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route72HiddenItem:
	dw EVENT_ROUTE_72_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route72DirectionsSign:
	ctxt "<UP>  Oxalis City"
	next "<DOWN><LEFT> Cresta Caper"
	next "<DOWN><RIGHT> Tunnel"
	next "   Clathrite"
	done

Route72IslandSign:
	signpostheader 7
	done

Route72_Trainer_1:
	trainer EVENT_ROUTE_72_TRAINER_1, YOUNGSTER, 1, .before_battle_text, .battle_won_text

	ctxt "Che faticaccia"
	line "fare l'Allenatore!"

	para "Non sai mai cosa"
	line "ha in serbo"
	cont "l'avversario!"
	done

.before_battle_text
	ctxt "Ehilà!"

	para "Se due Allenatori"
	line "si incrociano, la"
	cont "lotta ha inizio!"
	done

.battle_won_text
	ctxt "Cos'è successo?"
	done

Route72_Trainer_2:
	trainer EVENT_ROUTE_72_TRAINER_2, YOUNGSTER, 2, .before_battle_text, .battle_won_text

	ctxt "Bleh!"

	para "Se tu fossi il mio"
	line "prof, avrei preso"
	cont "un bel 2!"
	done

.before_battle_text
	ctxt "L'istruzione è la"
	line "chiave del"
	cont "successo."
	done

.battle_won_text
	ctxt "No! Bocciato!"
	done

Route72_Trainer_3:
	trainer EVENT_ROUTE_72_TRAINER_3, PICNICKER, 1, .before_battle_text, .battle_won_text

	ctxt "Non diventare mai"
	line "una lagna!"
	done

.before_battle_text
	ctxt "Oh, ciao."

	para "Ti va una bella"
	line "lotta?"
	done

.battle_won_text
	ctxt "Pazienza!"

	para "Mi sono divertita!"
	done

Route72_Trainer_4:
	trainer EVENT_ROUTE_72_TRAINER_4, POKEFANM, 1, .before_battle_text, .battle_won_text

	ctxt "Ho usato ferie e"
	line "malattie per far"
	para "collezione di"
	line "gadget di Pikachu!"
	done

.before_battle_text
	ctxt "Chi è il più gran"
	line "fan di Pikachu?"

	para "Eccolo qui."
	done

.battle_won_text
	ctxt "Pikachu mio<...>"
	done

Route72_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 37, 13, 1, ROUTE_72_GATE
	warp_def 37, 14, 2, ROUTE_72_GATE
	warp_def 7, 11, 7, ROUTE_72_GATE

.CoordEvents: db 0

.BGEvents: db 3
	signpost 11, 18, SIGNPOST_ITEM, Route72HiddenItem
	signpost 33, 17, SIGNPOST_LOAD, Route72DirectionsSign
	signpost 26,  4, SIGNPOST_LOAD, Route72IslandSign

.ObjectEvents: db 5
	person_event SPRITE_YOUNGSTER, 30, 10, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, Route72_Trainer_1, -1
	person_event SPRITE_YOUNGSTER, 14, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, Route72_Trainer_2, -1
	person_event SPRITE_PICNICKER, 28, 4, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 1, Route72_Trainer_3, -1
	person_event SPRITE_POKEFAN_M, 19, 4, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route72_Trainer_4, -1
	person_event SPRITE_POKE_BALL, 25, 19, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 2, PARLYZ_HEAL, EVENT_ROUTE_72_ITEM_PARLYZ_HEALS
