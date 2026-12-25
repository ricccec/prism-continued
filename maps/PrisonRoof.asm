PrisonRoof_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_OBJECTS, .Callback

.Callback
	checkevent EVENT_PRISON_ROOF_TRAINER_2
	sif false
		appear 2
	return

PrisonRoof_Trainer_1:
	trainer EVENT_PRISON_ROOF_TRAINER_1, OFFICER, 5, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	jumptextfaceplayer .after_battle_text

.before_battle_text
	ctxt "Che, che, che?"
	done

.battle_won_text
	text "Ehm<...>"
	done

.after_battle_text
	ctxt "Che è successo?"
	done

PrisonRoof_Trainer_2:
	trainer EVENT_PRISON_ROOF_TRAINER_2, OFFICER, 6, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	faceplayer
	showtext .after_battle_text_1
	showtext .after_battle_text_2
	jumptext .after_battle_text_3

.before_battle_text
	ctxt "Uffa, Grady,"
	line "concentrati."

	para "Odio dover badare"
	line "a questo tizio<...>"
	done

.battle_won_text
	ctxt "Un attimo, tu non"
	line "sei un detenuto?"
	done

.after_battle_text_1
	ctxt "Questa è davvero"
	line "una delle carceri"
	cont "peggiori in giro."

	para "I detenuti"
	line "potrebbero evadere"
	cont "quando gli pare."

	para "Ormai io e Grady"
	line "mandiamo avanti"
	para "quasi da soli la"
	line "sicurezza qui."

	para "Non è vero,"
	line "eh, Grady?"
	sdone

.after_battle_text_2
	ctxt "Grady: Eh?"
	sdone

.after_battle_text_3
	ctxt "Comunque, tu sei"
	line "solo un moccioso."

	para "Dovevano mandarti"
	line "al riformatorio."

	para "Vai alla sala"
	line "pesi e chiedi a"
	para "Paulie la nuova"
	line "password del"
	cont "seminterrato."

	para "È per colpa della"
	line "sua incompetenza"
	para "che dobbiamo"
	line "continuare a"
	cont "cambiarla<...>"
	done

PrisonRoof_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 1
	warp_def $b, $d, 2, PRISON_F2

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 2
	person_event SPRITE_OFFICER, 11, 12, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TRAINER, 1, PrisonRoof_Trainer_1, -1
	person_event SPRITE_OFFICER, 11, 14, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TRAINER, 1, PrisonRoof_Trainer_2, -1
