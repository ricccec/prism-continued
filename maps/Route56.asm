Route56_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route56DirectionsSign:
	ctxt "Baia Southedge"
	next "<UP> Sottopassaggio"
	next "<LEFT> Eagulou City"
	next "<RIGHT> Percorso 55"
	done

Route56HiddenItem_1:
	dw EVENT_ROUTE_56_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route56HiddenItem_2:
	dw EVENT_ROUTE_56_HIDDENITEM_SILVER_EGG
	db SILVER_EGG

Route56_Trainer_1:
	trainer EVENT_ROUTE_56_TRAINER_1, SWIMMERM, 7, .before_battle_text, .battle_won_text

	ctxt "La prossima volta"
	line "mi raso a zero:"
	para "dovrebbe farmi"
	line "nuotare più"
	cont "veloce, no?"
	done

.before_battle_text
	ctxt "Indovina quante"
	line "vasche ho fatto!"
	done

.battle_won_text
	ctxt "Ho nuotato avanti"
	line "e indietro"
	para "centinaia di"
	line "volte."

	para "Sul serio!"
	done

Route56_Trainer_2:
	trainer EVENT_ROUTE_56_TRAINER_2, SWIMMERF, 6, .before_battle_text, .battle_won_text

	ctxt "Vieni ad allenarti"
	line "con me, qualche"
	cont "volta."
	done

.before_battle_text
	ctxt "Guarda il mio"
	line "dorso!"
	done

.battle_won_text
	ctxt "Nuotare lottando è"
	line "emozionante!"
	done

Route56_Trainer_3:
	trainer EVENT_ROUTE_56_TRAINER_3, SWIMMERM, 8, .before_battle_text, .battle_won_text

	ctxt "Nuotare ti tiene"
	line "in forma."

	para "Con Surf si"
	line "allenano i tuoi"
	para "#mon, mica"
	line "tu!"
	done

.before_battle_text
	ctxt "Bracciata!"
	done

.battle_won_text
	ctxt "Questa lotta mi"
	line "stava facendo"
	cont "venire un colpo!"
	done

Route56_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $5, $23, 2, ROUTE_56_GATE_UNDERGROUND
	warp_def $d, $5d, 1, ROUTE_56_GATE

	;xy triggers
	db 0

	;signposts
	db 3
	signpost  2, 77, SIGNPOST_ITEM, Route56HiddenItem_1
	signpost 17, 52, SIGNPOST_ITEM, Route56HiddenItem_2
	signpost  7, 37, SIGNPOST_LOAD, Route56DirectionsSign

	;people-events
	db 3
	person_event SPRITE_SWIMMER_GUY, 11, 72, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route56_Trainer_1, -1
	person_event SPRITE_SWIMMER_GIRL, 13, 42, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route56_Trainer_2, -1
	person_event SPRITE_SWIMMER_GUY,  9, 23, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route56_Trainer_3, -1
