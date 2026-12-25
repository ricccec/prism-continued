EspoForest_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

EspoForestShrine:
	ctxt "I lati del"
	line "santuario sono"
	para "incisi con le"
	line "preghiere e i"
	para "ringraziamenti"
	line "della gente."

	para "Uno in particolare"
	line "attira il tuo"
	cont "sguardo."

	para "Dice:"
	line "<``>GRAZIE<...><''>"
	done

EspoForestShrineNPC:
	ctxt "Si dice che il"
	line "Bosco Espo sia"
	para "legato a un mondo"
	line "parallelo."

	para "Questa aura eterea"
	line "attira esseri con"
	para "poteri"
	line "psichici."
	done

EspoForest_Trainer_1:
	trainer EVENT_ESPO_FOREST_TRAINER_1, PSYCHIC_T, 9, .before_battle_text, .battle_won_text

	ctxt "Più tardi ho un"
	line "appuntamento qui e"
	para "non voglio"
	line "ragazzini curiosi"
	cont "tra i piedi."
	done

.before_battle_text
	ctxt "Via!"
	line "Via da questo"
	cont "bosco!"
	done

.battle_won_text
	ctxt "Qui non c'è"
	line "niente per te!"
	done

EspoForest_Trainer_2:
	trainer EVENT_ESPO_FOREST_TRAINER_2, MEDIUM, 8, .before_battle_text, .battle_won_text

	ctxt "<...>"

	para "<...>Oh, sto di"
	line "nuovo captando la"
	cont "radio, eh?"
	done

.before_battle_text
	ctxt "Le senti<...>"
	line "le voci<...>?"
	done

.battle_won_text
	ctxt "HOT 93.9 THE MIX!"
	line "LA RADIO NUMERO"
	para "UNO DI SOUTHERLY"
	line "CITY!"
	done

EspoForest_Trainer_3:
	trainer EVENT_ESPO_FOREST_TRAINER_3, PSYCHIC_T, 10, .before_battle_text, .battle_won_text

	ctxt "Qui la mia mente è"
	line "più lucida."

	para "La mia telecinesi"
	line "è più forte e i"
	para "miei #mon sono"
	line "in pace."
	done

.before_battle_text
	ctxt "Sai battere un"
	line "sensitivo che"
	para "gioca in casa"
	line "sua?"
	done

.battle_won_text
	ctxt "Come se ogni lotta"
	line "#mon fosse"
	cont "casa tua."
	done

EspoForest_Trainer_4:
	trainer EVENT_ESPO_FOREST_TRAINER_4, SAGE, 9, .before_battle_text, .battle_won_text

	ctxt "Certo, ci sono la"
	line "Torre d'Ottone e"
	para "quella di Latta,"
	line "ma io mi sono"
	para "formato alla"
	line "Torre Sprout."
	done

.before_battle_text
	ctxt "Hai mai sentito"
	line "delle grandi"
	cont "torri di Johto?"
	done

.battle_won_text
	ctxt "I miei poveri"
	line "germogli!"
	done

EspoForest_Trainer_Stamina:
	trainer EVENT_ESPO_FOREST_TRAINER_STAMINA, SUPER_NERD, 10, .before_battle_text, .battle_won_text

	ctxt "Una lotta che"
	line "valeva la pena!"

	para "Spero di sfidare"
	line "altri Allenatori"
	para "in gamba come"
	line "te!"
	done

.before_battle_text
	ctxt "Mi hanno cacciato"
	line "dalla Sfida"
	para "Resistenza di"
	line "Southerly."

	para "Dicono che"
	line "stroncavo troppe"
	para "serie di vittorie"
	line "dei giocatori!"

	para "Bah! Se vogliono"
	line "premiare i"
	para "deboli, facciano"
	line "pure!"
	done

.battle_won_text
	ctxt "Questo sì che è"
	line "talento!"
	done

EspoForest_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $3, $20, 1, ESPO_CLEARING
	warp_def $3, $21, 2, ESPO_CLEARING

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 16, 18, SIGNPOST_TEXT, EspoForestShrine
	signpost 16, 19, SIGNPOST_TEXT, EspoForestShrine

.ObjectEvents
	db 15
	person_event SPRITE_PSYCHIC, 12, 37, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, EspoForest_Trainer_1, -1
	person_event SPRITE_GRANNY, 26, 31, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 4, EspoForest_Trainer_2, -1
	person_event SPRITE_PSYCHIC, 25, 15, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, EspoForest_Trainer_3, -1
	person_event SPRITE_SAGE, 8, 12, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, EspoForest_Trainer_4, -1
	person_event SPRITE_SUPER_NERD, 6,  5, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 0, EspoForest_Trainer_Stamina, -1
	person_event SPRITE_SAGE, 15, 21, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, EspoForestShrineNPC, -1
	person_event SPRITE_POKE_BALL, 34, 39, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, POWER_HERB, EVENT_ESPO_FOREST_ITEM_POWER_HERB
	person_event SPRITE_POKE_BALL, 33, 11, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, DAWN_STONE, EVENT_ESPO_FOREST_ITEM_DAWN_STONE
	person_event SPRITE_FRUIT_TREE, 30, 22, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, RED_APRICORN_TREE_2, -1
	person_event SPRITE_FRUIT_TREE, 33, 35, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, BLUE_APRICORN_TREE_2, -1
	person_event SPRITE_FRUIT_TREE, 22, 35, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, YELLOW_APRICORN_TREE_2, -1
	person_event SPRITE_FRUIT_TREE, 17,  3, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, WHITE_APRICORN_TREE_2, -1
	person_event SPRITE_FRUIT_TREE, 15, 13, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, BLACK_APRICORN_TREE_2, -1
	person_event SPRITE_FRUIT_TREE, 34,  6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, PINK_APRICORN_TREE_2, -1
	person_event SPRITE_FRUIT_TREE, 23,  9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, ORANGE_APRICORN_TREE_2, -1
