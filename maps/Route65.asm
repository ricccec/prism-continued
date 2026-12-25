Route65_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route65HiddenItem:
	dw EVENT_ROUTE_65_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route65Sign:
	ctxt "Pendici Talrus"
	next "Via per la Lega"
	next "di Rijon"
	done

Route65_Trainer_1:
	trainer EVENT_ROUTE_65_TRAINER_1, JUGGLER, 4, .before_battle_text, .battle_won_text

	ctxt "Prova a insegnare"
	line "Metronomo ai tuoi"
	para "#mon per un po'"
	line "di sorpresa nella"
	cont "tua vita!"
	done

.before_battle_text
	ctxt "Cosa succederà?"

	para "Nessuno lo sa!"
	done

.battle_won_text
	ctxt "Ahah! Che"
	line "sciocchezza!"
	done

Route65_Trainer_2:
	trainer EVENT_ROUTE_65_TRAINER_2, POKEMANIAC, 3, .before_battle_text, .battle_won_text

	ctxt "Questo è davvero"
	line "un gran posto se"
	para "ti piace veder"
	line "passare tanti"
	para "#mon"
	line "potenti."
	done

.before_battle_text
	ctxt "Fufufu<...>"
	line "Il rettilineo"
	cont "finale."

	para "Qui gli Allenatori"
	line "in arrivo sono al"
	para "massimo della"
	line "vulnerabilità!"
	done

.battle_won_text
	ctxt "Suppongo che il"
	line "vulnerabile<...>"

	para "<...>fossi io<...>"
	done

Route65_Rival:
	trainer EVENT_ROUTE_65_RIVAL, RIVAL1, 5, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	jumptext .after_battle_text

.before_battle_text
	ctxt "Non andare"
	line "oltre."

	para "Da quando sono"
	line "evaso di prigione"
	para "giro questo mondo"
	line "con occhi diversi."

	para "La vita da"
	line "fuggitivo è dura"
	cont "e vuota."

	para "Quando di notte"
	line "sto sveglio coi"
	para "miei #mon"
	line "accanto, capisco"
	para "di essere grato"
	line "della loro"
	cont "presenza."

	para "Il legame con loro"
	line "è cresciuto"
	para "insieme alla mia"
	line "forza."

	para "È ora di mettere"
	line "alla prova la mia"
	para "forza in una"
	line "lotta!"
	done

.battle_won_text
	ctxt "Ho ancora molto da"
	line "imparare."
	done

.after_battle_text
	ctxt "So di aver fatto"
	line "del male agli"
	para "altri e ai miei"
	line "stessi #mon,"
	para "ma grazie al tuo"
	line "esempio sono"
	para "pronto a"
	line "ricominciare e a"
	para "diventare migliore"
	line "come Allenatore."

	para "Il modo in cui"
	line "lottano i tuoi"
	para "#mon riflette"
	line "la tua forza"
	para "interiore e la tua"
	line "determinazione."

	para "Un Allenatore come"
	line "te è destinato a"
	para "diventare"
	line "Campione."

	para "Alla prossima,"
	line "Allenatore."
	done

Route65_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $73, $d, 1, ROUTE_67_GATE
	warp_def $8b, $7, 1, JAERU_GATE
	warp_def $8b, $8, 2, JAERU_GATE

	;xy triggers
	db 0

	;signposts
	db 4
	signpost 136, 8, SIGNPOST_LOAD, Route65Sign
	signpost 21, 12, SIGNPOST_LOAD, Route65Sign
	signpost 100, 14, SIGNPOST_ITEM, Route65HiddenItem
	signpost 123, 4, SIGNPOST_JUMPSTD, qrcode, QR_ROUTE_65

	;people-events
	db 3
	person_event SPRITE_JUGGLER, 61, 10, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route65_Trainer_1, -1
	person_event SPRITE_POKEMANIAC, 42,  3, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, Route65_Trainer_2, -1
	person_event SPRITE_SILVER, 15, 11, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 5, Route65_Rival, -1
