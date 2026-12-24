SeashoreGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SeashoreGymHiddenItem_1:
	dw EVENT_SEASHORE_GYM_HIDDENITEM_PRISM_KEY
	db PRISM_KEY

SeashoreGymHiddenItem_2:
	dw EVENT_SEASHORE_GYM_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

SeashoreGymGuide:
	ctxt "Ehilà!"

	para "Questa è la"
	line "Palestra di"
	cont "Sheryl."

	para "Non farti ingan-"
	line "nare dai suoi"
	para "trucchi mentali:"
	line "sei in Palestra!"

	para "Usa #mon di"
	line "tipo Psico, quindi"
	cont "vacci con cautela."
	done

SeashoreGym_Trainer_1:
	trainer EVENT_SEASHORE_GYM_TRAINER_1, MEDIUM, 4, .before_battle_text, .battle_won_text

	ctxt "Riposati un"
	line "attimo, per una"
	cont "volta!"
	done

.before_battle_text
	ctxt "Shh<...>"
	line "Silenzio, piccolo"
	cont "mio<...>"
	done

.battle_won_text
	ctxt "Che forza<...>"
	line "Troppa forza<...>"
	done

SeashoreGym_Trainer_2:
	trainer EVENT_SEASHORE_GYM_TRAINER_2, PSYCHIC_T, 5, .before_battle_text, .battle_won_text

	ctxt "Lo stress rende"
	line "noi umani solo più"
	cont "deboli."
	done

.before_battle_text
	ctxt "Devi liberare la"
	line "mente, amico!"
	done

.battle_won_text
	ctxt "Forse dovrei farlo"
	line "io<...>!"
	done

SeashoreGym_Trainer_3:
	trainer EVENT_SEASHORE_GYM_TRAINER_3, MEDIUM, 5, .before_battle_text, .battle_won_text

	ctxt "Lasciami in pace,"
	line "ti prego!"
	done

.before_battle_text
	ctxt "Demoni, sparite!"
	done

.battle_won_text
	ctxt "Hanno vinto i"
	line "demoni!"
	done

SeashoreGym_Trainer_4:
	trainer EVENT_SEASHORE_GYM_TRAINER_4, PSYCHIC_T, 4, .before_battle_text, .battle_won_text

	ctxt "Eh, perché non ha"
	line "funzionato?"
	done

.before_battle_text
	ctxt "Bene, alziamo il"
	line "livello!"
	done

.battle_won_text
	ctxt "Non c'era"
	line "partita<...>"
	done

SeashoreGymLeader:
	faceplayer
	opentext
	checkflag ENGINE_PSIBADGE
	sif true
		jumptext .already_battled_text
	writetext .before_battle_text
	closetext
	winlosstext .battle_won_text, 0
	loadtrainer SHERYL, 1
	startbattle
	reloadmapafterbattle
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	playmusic MUSIC_JOHTO_GYM
	setflag ENGINE_PSIBADGE
	jumptext .after_badge_text

.before_battle_text
	ctxt "Sheryl: Ecco di"
	line "nuovo qualcuno in"
	para "cerca della mia"
	line "Medaglia Psico."

	para "Sento che hai il"
	line "cuore e l'animo di"
	para "un vero"
	line "Allenatore."

	para "Un animo come"
	line "quello di Brown,"
	para "che affrontai"
	line "molti anni fa<...>"

	para "Sarà proprio un"
	line "bel divertimento<...>"
	sdone

.battle_won_text
	ctxt "Sheryl: Proprio"
	line "come pensavo!"

	para "Grazie per la"
	line "lotta; prendi pure"
	para "la mia Medaglia"
	line "Psico!"
	done

.received_badge_text
	ctxt "<PLAYER> riceve la"
	line "Medaglia Psico."
	done

.after_badge_text
	ctxt "Sheryl: Ho come"
	line "l'impressione che"
	para "la tua caccia alle"
	line "Medaglie non"
	para "finirà mai."

	para "Sosterrò la tua"
	line "impresa. Non"
	cont "mollare mai!"
	done

.already_battled_text
	ctxt "Non mollare mai!"
	line "Mostra al mondo"
	para "quanto sai"
	line "allenare!"
	done

SeashoreGym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $d, $20, 5, SEASHORE_CITY
	warp_def $19, $17, 3, SEASHORE_GYM
	warp_def $f, $19, 2, SEASHORE_GYM

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 14, 29, SIGNPOST_ITEM, SeashoreGymHiddenItem_1
	signpost 17, 21, SIGNPOST_ITEM, SeashoreGymHiddenItem_2

	;people-events
	db 6
	person_event SPRITE_SHERYL, 6, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, SeashoreGymLeader, -1
	person_event SPRITE_GRANNY, 19, 24, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, SeashoreGym_Trainer_1, -1
	person_event SPRITE_PSYCHIC, 5, 19, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, SeashoreGym_Trainer_2, -1
	person_event SPRITE_GRANNY, 20, 14, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 2, SeashoreGym_Trainer_3, -1
	person_event SPRITE_PSYCHIC, 24, 32, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, SeashoreGym_Trainer_4, -1
	person_event SPRITE_GYM_GUY, 14, 31, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, SeashoreGymGuide, -1
