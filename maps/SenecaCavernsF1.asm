SenecaCavernsF1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SenecaCavernsF1_Trainer_1:
	trainer EVENT_SENECACAVERNSF1_TRAINER_1, BURGLAR, 2, .before_battle_text, .battle_won_text

	ctxt "Ora mi tocca"
	line "andare a piedi"
	para "fino al Centro"
	line "#mon."
	done

.before_battle_text
	ctxt "Impossibile che un"
	line "frugoletto come te"
	cont "mi tenga testa!"
	done

.battle_won_text
	ctxt "Battuto al mio"
	line "stesso gioco<...>"
	done

SenecaCavernsF1_Trainer_2:
	trainer EVENT_SENECACAVERNSF1_TRAINER_2, BIRD_KEEPER, 7, .before_battle_text, .battle_won_text

	ctxt "Appena li curo,"
	line "saranno pronti a"
	cont "farti a pezzi."
	done

.before_battle_text
	ctxt "Ammira i tuoi"
	line "avversari alati!"
	done

.battle_won_text
	ctxt "Che sfortuna!"
	done

SenecaCavernsF1_Trainer_3:
	trainer EVENT_SENECACAVERNSF1_TRAINER_3, GUITARIST, 2, .before_battle_text, .battle_won_text

	ctxt "Niente mi"
	line "impedirà mai di"
	cont "fare del rock!"
	done

.before_battle_text
	ctxt "Che bella acustica"
	line "qui, eh?"
	done

.battle_won_text
	text "Ahia!"
	done

SenecaCavernsF1_Trainer_4:
	trainer EVENT_SENECACAVERNSF1_TRAINER_4, FIREBREATHER, 9, .before_battle_text, .battle_won_text

	ctxt "C'è chi pensa che"
	line "il lato est della"
	para "grotta ospiti la"
	line "Lega di Rijon."

	para "Molto divertente."
	done

.before_battle_text
	ctxt "Lanciafiamme!"
	done

.battle_won_text
	ctxt "Ottimo. Ora mi"
	line "serve un"
	cont "Antiscottat."
	done

SenecaCavernsF1_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 5
	warp_def $1c, $20, 3, ROUTE_67
	warp_def $9, $21, 4, SENECACAVERNSB2F
	warp_def $5, $1b, 3, SENECACAVERNSB1F
	warp_def $b, $d, 1, SENECACAVERNSB1F
	warp_def $1c, $c, 2, ROUTE_67

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 7
	person_event SPRITE_BURGLAR, 20, 37, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, SenecaCavernsF1_Trainer_1, -1
	person_event SPRITE_BIRDKEEPER, 10, 40, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, SenecaCavernsF1_Trainer_2, -1
	person_event SPRITE_ROCKER, 16, 13, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, SenecaCavernsF1_Trainer_3, -1
	person_event SPRITE_FIREBREATHER, 28, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, SenecaCavernsF1_Trainer_4, -1
	person_event SPRITE_POKE_BALL, 17, 41, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PP_UP, EVENT_SENECACAVERNSF1_ITEM_PP_UP
	person_event SPRITE_POKE_BALL, 16, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, ELIXIR, EVENT_SENECACAVERNSF1_ITEM_ELIXIR
	person_event SPRITE_ROCK, 20, 35, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
