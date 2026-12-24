SenecaCavernsB1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SenecaCavernsB1F_Trainer_1:
	trainer EVENT_SENECACAVERNSB1F_TRAINER_1, POKEFANM, 5, .before_battle_text, .battle_won_text

	ctxt "Devo allenarmi di"
	line "più!"
	done

.before_battle_text
	ctxt "Sono PRONTISSIMO"
	line "per la Lega!"
	done

.battle_won_text
	ctxt "Forse no!"

	para "Forse no<...>"
	done

SenecaCavernsB1F_Trainer_2:
	trainer EVENT_SENECACAVERNSB1F_TRAINER_2, HIKER, 14, .before_battle_text, .battle_won_text

	ctxt "Le grotte sono"
	line "come case, ma"
	para "costruite dai"
	line "#mon e da"
	cont "Madre Natura."
	done

.before_battle_text
	ctxt "Questo tunnel è"
	line "costruito"
	cont "magnificamente."
	done

.battle_won_text
	ctxt "Oh, aspetta,"
	line "stavamo lottando?"

	para "Scusa, mi ero"
	line "distratto."
	done

SenecaCavernsB1F_Trainer_3:
	trainer EVENT_SENECACAVERNSB1F_TRAINER_3, GENTLEMAN, 4, .before_battle_text, .battle_won_text

	ctxt "Non volevo farti"
	line "subire"
	para "un'umiliazione"
	line "alla Lega di"
	cont "Rijon."

	para "Visto che mi hai"
	line "battuto, forse"
	para "l'umiliazione"
	line "gliela farai tu!"
	done

.before_battle_text
	ctxt "Un momento,"
	line "giovane."

	para "Hai una gran"
	line "fretta, vero?"
	done

.battle_won_text
	ctxt "Beh, ora mi sento"
	line "meglio."
	done

SenecaCavernsB1F_Trainer_4:
	trainer EVENT_SENECACAVERNSB1F_TRAINER_4, SCIENTIST, 3, .before_battle_text, .battle_won_text

	ctxt "Se avessi una sola"
	line "parola per questa"
	cont "grotta, sarebbe<...>"

	para "Affascinante."
	done

.before_battle_text
	ctxt "Questa grotta è il"
	line "sogno di ogni"
	cont "geologo!"
	done

.battle_won_text
	text "Beh<...>"
	done

SenecaCavernsB1F_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $3, $b, 4, SENECACAVERNSF1
	warp_def $10, $2, 1, SENECACAVERNSB2F
	warp_def $3, $2d, 3, SENECACAVERNSF1

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_POKEFAN_M, 19, 29, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, SenecaCavernsB1F_Trainer_1, -1
	person_event SPRITE_HIKER, 32, 34, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, SenecaCavernsB1F_Trainer_2, -1
	person_event SPRITE_GENTLEMAN, 17, 45, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, SenecaCavernsB1F_Trainer_3, -1
	person_event SPRITE_SCIENTIST, 10, 6, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, SenecaCavernsB1F_Trainer_4, -1
