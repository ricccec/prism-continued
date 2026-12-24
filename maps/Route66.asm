Route66_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route66HiddenItem:
	dw EVENT_ROUTE_66_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route66DirectionsSign:
	ctxt "Stretto di Rijon"
	next "<UP> Owsauri City"
	done

Route66_Trainer_1:
	trainer EVENT_ROUTE_66_TRAINER_1, SWIMMERF, 5, .before_battle_text, .battle_won_text

	ctxt "Dovrebbero fare"
	line "un'olimpiade di"
	cont "lotte #mon."

	para "È solo un'idea!"
	done

.before_battle_text
	ctxt "Guardami, sono"
	line "Ye Shiwen!"
	done

.battle_won_text
	ctxt "Come, non guardi"
	line "le olimpiadi?"
	done

Route66_Trainer_2:
	trainer EVENT_ROUTE_66_TRAINER_2, SWIMMERM, 5, .before_battle_text, .battle_won_text

	ctxt "Magari un giorno"
	line "nuoterai tu,"
	para "invece di farti"
	line "trasportare."
	done

.before_battle_text
	ctxt "Questo lago è"
	line "perfetto per fare"
	cont "le mie vasche."
	done

.battle_won_text
	ctxt "Peccato che a"
	line "pochi piaccia"
	para "allenare #mon"
	line "in acqua."
	done

Route66_Trainer_3:
	trainer EVENT_ROUTE_66_TRAINER_3, SWIMMERM, 6, .before_battle_text, .battle_won_text

	ctxt "Gli Allenatori"
	line "scelgono tipi"
	para "affini alle loro"
	line "passioni."

	para "Logico, no?"
	done

.before_battle_text
	ctxt "Sono un nuotatore:"
	line "devo usare #mon"
	cont "d'acqua, no?"
	done

.battle_won_text
	ctxt "Ahah, scherzavo!"

	para "Come, hai colto"
	line "il mio sarcasmo?"
	done

Route66_MapEventHeader:: db 0, 0

.Warps: db 0

.CoordEvents: db 0

.BGEvents: db 2
	signpost 9, 11, SIGNPOST_LOAD, Route66DirectionsSign
	signpost 11, 18, SIGNPOST_ITEM, Route66HiddenItem

.ObjectEvents: db 4
	person_event SPRITE_POKE_BALL, 31, 13, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_BOIL, 0, EVENT_ROUTE_66_TM
	person_event SPRITE_SWIMMER_GIRL, 21, 7, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route66_Trainer_1, -1
	person_event SPRITE_SWIMMER_GUY, 18, 14, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route66_Trainer_2, -1
	person_event SPRITE_SWIMMER_GUY, 30, 3, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route66_Trainer_3, -1
