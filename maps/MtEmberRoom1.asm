MtEmberRoom1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MtEmberRoom1_Trainer_1:
	trainer EVENT_MT_EMBER_ROOM1_TRAINER, COOLTRAINERM, 13, .before_battle_text, .battle_won_text

	ctxt "Bene, ora non ho"
	line "più #mon, né"
	para "cure, e nessun"
	line "modo di tornare."

	para "Mi hai lasciato"
	line "qui a morire di"
	cont "fame."

	para "Beh, complimenti!"
	done

.before_battle_text
	ctxt "Stavo andando a"
	line "Via Tizzone per"
	para "mettere alla"
	line "prova me e i"
	cont "miei #mon."

	para "Ma il sentiero è"
	line "bloccato!"

	para "Mi accontenterò"
	line "di te."
	done

.battle_won_text
	ctxt "Non dirmi che è"
	line "colpa mia!"
	done

; FIXME Remove this
MtEmberRoom1NPC:
	ctxt "Oh<...> ciao!"

	para "Sto cercando di"
	line "andare a Via"
	cont "Tizzone."

	para "Però questa"
	line "roccia è proprio"
	cont "dura."

	para "Se i dev mi"
	line "aiutano, potrai"
	para "andare a Via"
	line "Tizzone e anche"
	cont "altrove!"
	done

MtEmberRoom1_MapEventHeader:: db 0, 0

.Warps
	db 4
	warp_def $10, $c, 2, MT_EMBER_ENTRANCE
	warp_def $11, $2, 1, MT_EMBER
	warp_def $11, $3, 1, MT_EMBER
	warp_def $2, $c, 1, MT_EMBER_SMALL_ROOM

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	; person_event SPRITE_MINER, 5, 11, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MtEmberRoom1NPC, -1
	person_event SPRITE_COOLTRAINER_M,  7,  5, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, MtEmberRoom1_Trainer_1, -1
