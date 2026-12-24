Route80_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route80ProphetSign:
	ctxt "Profeta di Naljo"
	done

Route80IslandSign:
	signpostheader 7
	done

Route80_Trainer_1:
	trainer EVENT_ROUTE_80_TRAINER_1, SWIMMERM, 2, .before_battle_text, .battle_won_text

	ctxt "So nuotare ben"
	line "lontano dalla"
	para "costa. Una volta"
	line "feci @"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_text
	ret z
	ld hl, .imperial_text
	ret
.metric_text
	ctxt "1 chilometro!"
	done
.imperial_text
	ctxt "mezzo miglio!"
	done

.before_battle_text
	ctxt "Sono carichissimo!"
	done

.battle_won_text
	ctxt "Come, ho già"
	line "finito i #mon?"
	done

Route80_Trainer_2:
	trainer EVENT_ROUTE_80_TRAINER_2, SWIMMERM, 1, .before_battle_text, .battle_won_text

	ctxt "Tutte queste"
	line "vasche mi tonifi-"
	cont "cano i muscoli."

	para "Con questo fisico"
	line "conquisterò tutte"
	para "le ragazze che"
	line "voglio, baby!"
	done

.before_battle_text
	ctxt "La mia centesima"
	line "vasca di oggi!"

	para "Pausa: è l'ora di"
	line "una lotta!"
	done

.battle_won_text
	ctxt "Beh, si torna a"
	line "nuotare!"
	done

Route80_Trainer_3:
	trainer EVENT_ROUTE_80_TRAINER_3, SWIMMERF, 2, .before_battle_text, Route80_Trainers_3_5_BattleWon_Text

	ctxt "Le violente"
	line "tempeste di qui"
	para "hanno ucciso altri"
	line "fuggitivi."

	para "Bisogna stare"
	line "attenti quando si"
	para "viaggia su questo"
	line "percorso."
	done

.before_battle_text
	ctxt "Sto cercando di"
	line "fuggire da quella"
	cont "orrenda prigione."

	para "Non mi fermerai,"
	line "mai."
	done

Route80_Trainer_4:
	trainer EVENT_ROUTE_80_TRAINER_4, FISHER, 5, .before_battle_text, .battle_won_text

	ctxt "Quel pescatore era"
	line "un lontano parente"
	para "del guru della"
	line "pesca."
	done

.before_battle_text
	ctxt "Ho preso questi"
	line "#mon con un amo"
	cont "proprio buono!"
	done

.battle_won_text
	ctxt "Beh, se l'amo si"
	line "chiama <``>buono<''><...>"

	para "È pubblicità"
	line "ingannevole?"
	done

Route80_Trainer_5:
	trainer EVENT_ROUTE_80_TRAINER_5, SWIMMERF, 1, .before_battle_text, Route80_Trainers_3_5_BattleWon_Text

	ctxt "In questa parte di"
	line "Naljo ci sono"
	cont "spesso temporali."

	para "Non so bene che"
	line "senso abbia."
	done

.before_battle_text
	ctxt "Questo percorso ha"
	line "un clima davvero"
	cont "strano."
	done

Route80_Trainer_6:
	trainer EVENT_ROUTE_80_TRAINER_6, FISHER, 6, .before_battle_text, .battle_won_text

	ctxt "Qui non può starci"
	line "nessuno tranne me,"
	cont "chiaro?"
	done

.before_battle_text
	ctxt "Ehi, tu. Questo è"
	line "il mio posto di"
	cont "pesca."
	done

.battle_won_text
	text "Beh<...>"
	done

Route80_Trainers_3_5_BattleWon_Text:
	ctxt "Non si nuota con"
	line "la tempesta!"
	done

Route80_MapEventHeader:: db 0, 0

.Warps: db 4
	warp_def 6, 6, 3, ROUTE_81_EASTGATE
	warp_def 7, 6, 4, ROUTE_81_EASTGATE
	warp_def 5, 9, 1, ROUTE_80_NOBU
	warp_def 37, 6, 2, SAXIFRAGE_EXITS

.CoordEvents: db 0

.BGEvents: db 3
	signpost 6, 10, SIGNPOST_TEXT, Route80ProphetSign
	signpost 4, 12, SIGNPOST_JUMPSTD, qrcode, QR_ROUTE_80
	signpost  8,  6, SIGNPOST_LOAD, Route80IslandSign

.ObjectEvents: db 9
	person_event SPRITE_POKE_BALL, 22, 36, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_THUNDER, 0, EVENT_ROUTE_80_TM_THUNDER
	person_event SPRITE_POKE_BALL, 19, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, DRAGON_SCALE, EVENT_ROUTE_80_ITEM_DRAGON_SCALE
	person_event SPRITE_SWIMMER_GUY, 22, 21, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route80_Trainer_1, -1
	person_event SPRITE_SWIMMER_GUY, 41, 28, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route80_Trainer_2, -1
	person_event SPRITE_SWIMMER_GIRL, 45, 11, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, Route80_Trainer_3, -1
	person_event SPRITE_FISHER, 18, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, Route80_Trainer_4, -1
	person_event SPRITE_SWIMMER_GIRL, 8, 24, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route80_Trainer_5, -1
	person_event SPRITE_FISHER, 14, 22, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, Route80_Trainer_6, -1
	person_event SPRITE_BOULDER, 41, 7, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
