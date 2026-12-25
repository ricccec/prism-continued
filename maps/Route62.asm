Route62_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route62HiddenItem:
	dw EVENT_ROUTE_62_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route62Sign:
	ctxt "Campi Castro"
	next "La via per molte"
	next "città!"
	done

Route62_Trainer_1:
	trainer EVENT_ROUTE_62_TRAINER_1, GENTLEMAN, 3, .before_battle_text, .battle_won_text

	ctxt "Devo rispettare le"
	line "loro convinzioni."

	para "Un altro modo per"
	line "arrivare a Eagulou"
	para "è un passaggio"
	line "sotterraneo che"
	para "si collega a"
	line "Moraga."

	para "Spero non abbiano"
	line "bloccato anche"
	cont "quello!"
	done

.before_battle_text
	ctxt "Sono in ritardo"
	line "per la riunione!"
	done

.battle_won_text
	ctxt "Avranno un buon"
	line "motivo per aver"
	para "bloccato la via"
	line "per Eagulou."
	done

Route62_Trainer_2:
	trainer EVENT_ROUTE_62_TRAINER_2, BLACKBELT_T, 11, .before_battle_text, .battle_won_text

	ctxt "Sembravano saggi:"
	line "avranno un buon"
	cont "motivo."
	done

.before_battle_text
	ctxt "Pare che i pugni"
	line "da soli non mi"
	para "portino alla"
	line "Palestra di Joe."
	done

.battle_won_text
	ctxt "Se la via fosse"
	line "aperta, questa"
	para "squadra avrebbe"
	line "già quella"
	cont "Palestra!"
	done

Route62_Trainer_3:
	trainer EVENT_ROUTE_62_TRAINER_3, SAGE, 6, .before_battle_text, .battle_won_text

	ctxt "Devo restare coi"
	line "miei amici."

	para "Hanno tutti paura"
	line "di Varaneous."
	done

.before_battle_text
	ctxt "Ah, quindi hai"
	line "conosciuto i miei"
	cont "amici?"
	done

.battle_won_text
	ctxt "Che modi scortesi."
	done

Route62_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def 5, 45, 1, ROUTE_62_GATE
	warp_def 5, 12, 2, ROUTE_61_GATE_NORTH

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 5, 27, SIGNPOST_LOAD, Route62Sign
	signpost 14, 36, SIGNPOST_ITEM, Route62HiddenItem

	;people-events
	db 3
	person_event SPRITE_GENTLEMAN, 11, 16, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, Route62_Trainer_1, -1
	person_event SPRITE_BLACK_BELT, 10, 31, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, Route62_Trainer_2, -1
	person_event SPRITE_SAGE, 6, 41, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route62_Trainer_3, -1
