MtEmberSouth_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

; ***** Map callbacks *****

; ***** *****

; ***** Event header *****
MtEmberSouth_Trainer_1:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_1, BEAUTY, 6, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA"
	done

.defeated_text
	ctxt "BLA"
	done

MtEmberSouth_Trainer_2:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_2, FISHER, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "Shhh, è il mio"
	line "sport segreto!"
	done

.defeated_text
	ctxt "Stai spaventando"
	line "i pesci."
	done

MtEmberSouth_Trainer_3:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_3, COOLTRAINERM, 11, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "Stai andando a"
	line "Primisola?"
	done

.defeated_text
	ctxt "Sono sbalordito!"
	done

MtEmberSouth_Trainer_4:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_4, FISHER, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "BLA"
	done

MtEmberSouthNPC:
	ctxt "Come sono finito"
	line "qui?"
	para "<...>"
	para "Fatti gli affari"
	line "tuoi!"
	done

MtEmberSouth_Trainer_5:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_5, SWIMMERF, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "Quello laggiù..."
	para "Mi sembra un"
	line "tipo losco."
	done

.defeated_text
	ctxt "Tu invece mi"
	line "piaci!"
	done

MtEmberSouthSuperRepel:
	dw EVENT_MT_EMBER_SOUTH_HIDDENITEM_SUPER_REPEL
	db SUPER_REPEL

MtEmberSouthRevive:
	dw EVENT_MT_EMBER_SOUTH_HIDDENITEM_REVIVE
	db REVIVE

MtEmberSouth_Trainer_6:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_6, MINER, 1, .before_battle_text, .defeated_text

	ctxt "Anni fa un'enorme"
	line "frana ha bloccato"
	cont "il passaggio a"
	cont "sud."
	para "Oggi tocca fare"
	line "il giro più lungo"
	cont "dal lato ovest."
	done

.before_battle_text
	ctxt "Una volta c'era"
	line "una via più corta"
	para "per la cima del"
	line "Monte Brace."
	done

.defeated_text
	ctxt "BLA"
	done

MtEmberSouth_Trainer_7:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_7, SWIMMERM, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "BLA"
	done

MtEmberSouthSign:
	ctxt "<UP> Centro #mon"
	line "<RIGHT><DOWN> Via Tizzone"
	done

MtEmberSouthNPC2:
	ctxt "Primisola è là,"
	line "da qualche parte"
	cont "all'orizzonte<...>"
	para "Certi giorni"
	line "l'aria è così"
	cont "limpida"
	para "che si riesce a"
	line "vederla!"
	done

MtEmberSouth_Trainer_8:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_8, HIKER, 1, .before_battle_text, .defeated_text

	ctxt "Ho sentito che"
	line "hanno costruito"
	cont "un Centro #mon."
	para "La mappa dice che"
	line "siamo vicini."
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "I miei #mon"
	line "devono riposare."
	done

MtEmberSouth_MapEventHeader:: db 0, 0

.Warps
	db 0

.CoordEvents
	db 0

.BGEvents
	db 3
	signpost 14, 31, SIGNPOST_ITEM, MtEmberSouthSuperRepel
	signpost 7, 42, SIGNPOST_ITEM, MtEmberSouthRevive
	signpost 13, 73, SIGNPOST_TEXT, MtEmberSouthSign

.ObjectEvents
	db 15
	person_event SPRITE_R_BEAUTY, 8, 23, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, MtEmberSouth_Trainer_1, -1
	person_event SPRITE_ROCK, 8, 29, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_POKE_BALL, 4, 28, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, FULL_HEAL, EVENT_MT_EMBER_SOUTH_ITEM_FULL_HEAL
	person_event SPRITE_ROCK, 10, 36, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_FISHER, 17, 41, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, MtEmberSouth_Trainer_2, -1
	person_event SPRITE_ROCK, 6, 12, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_ROCK, 5, 18, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_COOLTRAINER_M, 6, 15, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, MtEmberSouth_Trainer_3, -1
	person_event SPRITE_FISHER, 16, 9, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, MtEmberSouth_Trainer_4, -1
	person_event SPRITE_CAMPER, 13, 3, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, MtEmberSouthNPC, -1
	person_event SPRITE_SWIMMER_GIRL, 16, 26, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, MtEmberSouth_Trainer_5, -1
	person_event SPRITE_MINER, 16, 52, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, MtEmberSouth_Trainer_6, -1
	person_event SPRITE_SWIMMER_GUY, 17, 61, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_GENERICTRAINER, 3, MtEmberSouth_Trainer_7, -1
	person_event SPRITE_COOLTRAINER_F, 12, 67, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_ORANGE, PERSONTYPE_TEXTFP, 0, MtEmberSouthNPC2, -1
	person_event SPRITE_HIKER, 6, 45, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, MtEmberSouth_Trainer_8, -1
