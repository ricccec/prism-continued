SouthSoutherly_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SouthSoutherlyHiddenItem:
	dw EVENT_SOUTH_SOUTHERLY_HIDDENITEM_BIG_PEARL
	db BIG_PEARL

SouthSoutherly_Trainer_1:
	trainer EVENT_SOUTH_SOUTHERLY_TRAINER_1, FISHER, 11, .before_battle_text, .battle_won_text

	ctxt "A volte abboccano,"
	line "a volte no."
	done

.before_battle_text
	ctxt "Questo è il mio"
	line "posto di pesca"
	para "preferito, e tu"
	line "sei d'intralcio!"
	done

.battle_won_text
	ctxt "E va bene,"
	line "pescherò standoti"
	cont "alla larga<...>"
	done

SouthSoutherly_Trainer_2:
	trainer EVENT_SOUTH_SOUTHERLY_TRAINER_2, SWIMMERM, 12, .before_battle_text, .battle_won_text

	ctxt "Vai, vai a goderti"
	line "le meraviglie di"
	cont "Tunod!"
	done

.before_battle_text
	ctxt "Ci sei quasi!"

	para "Ma prima, ancora"
	line "una lotta!"
	done

.battle_won_text
	ctxt "Beh, hai mostrato"
	line "quanto vali."
	done

SouthSoutherly_Trainer_3:
	trainer EVENT_SOUTH_SOUTHERLY_TRAINER_3, SWIMMERM, 13, .before_battle_text, .battle_won_text

	ctxt "Rilassati un po'."

	para "Per me la vita è"
	line "tutta una"
	cont "barzelletta."
	done

.before_battle_text
	ctxt "Southerly sta a"
	line "nord."

	para "Esilarante, eh?"
	done

.battle_won_text
	ctxt "La prendi troppo"
	line "sul serio."
	done

SouthSoutherly_Trainer_4:
	trainer EVENT_SOUTH_SOUTHERLY_TRAINER_4, SWIMMERF, 9, .before_battle_text, .battle_won_text

	ctxt "Mi dimentico"
	line "sempre di portare"
	cont "il Repellente."
	done

.before_battle_text
	ctxt "Ci sono troppi"
	line "Tentacool."

	para "E non è per"
	line "niente cool!"
	done

.battle_won_text
	ctxt "Adesso sei ancora"
	line "più seccante."
	done

SouthSoutherly_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 0

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 29,  7, SIGNPOST_ITEM, SouthSoutherlyHiddenItem

	;people-events
	db 5
	person_event SPRITE_FISHER, 18, 14, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, SouthSoutherly_Trainer_1, -1
	person_event SPRITE_SWIMMER_GUY, 6, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, SouthSoutherly_Trainer_2, -1
	person_event SPRITE_SWIMMER_GUY, 54, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, SouthSoutherly_Trainer_3, -1
	person_event SPRITE_SWIMMER_GIRL, 31, 12, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 5, SouthSoutherly_Trainer_4, -1
	person_event SPRITE_POKE_BALL, 33, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_SUBSTITUTE, 0, EVENT_SOUTH_SOUTHERLY_TM
