Route75_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route75HiddenItem_1:
	dw EVENT_ROUTE_75_HIDDENITEM_SAPPHIRE_EGG
	db SAPPHIRE_EGG

Route75HiddenItem_2:
	dw EVENT_ROUTE_75_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route75_Trainer_1:
	trainer EVENT_ROUTE_75_TRAINER_1, SCHOOLBOY, 2, .before_battle_text, .battle_won_text

	ctxt "La scuola mi tiene"
	line "troppo occupato<...>"
	done

.before_battle_text
	ctxt "Ora provo una cosa"
	line "imparata oggi a"
	cont "scuola."
	done

.battle_won_text
	ctxt "Avrò studiato"
	line "poco, immagino."
	done

Route75_Trainer_2:
	trainer EVENT_ROUTE_75_TRAINER_2, LASS, 1, .before_battle_text, .battle_won_text

	ctxt "Mi servono delle"
	line "Scarpe da"
	cont "Corsa!"
	done

.before_battle_text
	ctxt "Niente male, ma<...>"
	line "non abbastanza"
	cont "per me!"
	done

.battle_won_text
	ctxt "Capisco. Quindi si"
	line "può lottare così."
	done

Route75_Trainer_3:
	trainer EVENT_ROUTE_75_TRAINER_3, BIRD_KEEPER, 2, .before_battle_text, .battle_won_text

	ctxt "Un giorno sarò"
	line "bravo come il mio"
	cont "idolo Valerio!"
	done

.before_battle_text
	ctxt "Che grazia nei"
	line "colpi dei #mon!"
	done

.battle_won_text
	ctxt "Ma a me piace"
	line "mettermi in"
	cont "mostra<...>"
	done

Route75_Trainer_4:
	trainer EVENT_ROUTE_75_TRAINER_4, BEAUTY, 2, .before_battle_text, .battle_won_text

	ctxt "Mi bastano i miei"
	line "#mon per essere"
	cont "felice."
	done

.before_battle_text
	ctxt "Ho dei #mon"
	line "carini, guarda!"
	done

.battle_won_text
	ctxt "La dolcezza da"
	line "sola non vince?"
	done

Route75_Trainer_5:
	trainer EVENT_ROUTE_75_TRAINER_5, SAILOR, 2, .before_battle_text, .battle_won_text

	ctxt "Qual era la"
	line "regione a nord?"
	done

.before_battle_text
	ctxt "Oh, cavolo!"

	para "Che è successo"
	line "al ponte?"
	done

.battle_won_text
	ctxt "Che classe! Sei di"
	line "livello mondiale!"
	done

Route75_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $6, $25, 1, LAUREL_GATE
	warp_def $7, $25, 2, LAUREL_GATE

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 11, 36, SIGNPOST_ITEM, Route75HiddenItem_1
	signpost 13, 18, SIGNPOST_ITEM, Route75HiddenItem_2

	;people-events
	db 6
	person_event SPRITE_SCHOOLBOY, 10, 9, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route75_Trainer_1, -1
	person_event SPRITE_LASS, 6, 35, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route75_Trainer_2, -1
	person_event SPRITE_BIRDKEEPER, 10, 33, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route75_Trainer_3, -1
	person_event SPRITE_BEAUTY, 10, 18, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route75_Trainer_4, -1
	person_event SPRITE_SAILOR, 6, 23, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, Route75_Trainer_5, -1
	person_event SPRITE_POKE_BALL, 4, 5, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PP_UP, EVENT_ROUTE_75_ITEM_PP_UP
