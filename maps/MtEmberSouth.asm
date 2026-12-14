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
	ctxt "Shhh, this is my"
	line "secret sport!"
	done

.defeated_text
	ctxt "You're scaring the"
	line "fishes."
	done

MtEmberSouth_Trainer_3:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_3, COOLTRAINERM, 11, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "Are you headed for"
	line "One Island?"
	done

.defeated_text
	ctxt "I'm baffled!"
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
	ctxt "How did I get"
	line "here?"
	para "<...>"
	para "Mind your own"
	line "business!"
	done

MtEmberSouth_Trainer_5:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_5, SWIMMERF, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "That guy over"
	line "there..."
	para "I think he's a"
	line "creep."
	done

.defeated_text
	ctxt "You're not a creep!"
	done

MtEmberSouthSuperRepel:
	dw EVENT_MT_EMBER_SOUTH_HIDDENITEM_SUPER_REPEL
	db SUPER_REPEL

MtEmberSouthRevive:
	dw EVENT_MT_EMBER_SOUTH_HIDDENITEM_REVIVE
	db REVIVE

MtEmberSouth_Trainer_6:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_6, MINER, 1, .before_battle_text, .defeated_text

	ctxt "Years ago a giant"
	line "landslide has"
	cont "blocked the south"
	cont "passage."
	para "Nowadays people"
	line "are forced to take"
	cont "the longer path on"
	cont "the west side."
	done

.before_battle_text
	ctxt "There used to be a"
	line "faster path to the"
	para "peak of Mt. Ember."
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
	ctxt "<UP> #mon Center"
	line "<RIGHT><DOWN> Kindle Road"
	done

MtEmberSouthNPC2:
	ctxt "One Island is"
	line "somewhere on the"
	cont "horizon<...>"
	para "Some days the air"
	line "is so thin and"
	cont "crisp"
	para "that you could see"
	line "it!"
	done

MtEmberSouth_Trainer_8:
	trainer EVENT_MT_EMBER_SOUTH_TRAINER_8, HIKER, 1, .before_battle_text, .defeated_text

	ctxt "I heard they've"
	line "built a #mon"
	cont "Center."
	para "My map says we're"
	line "very close."
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "My #mon need"
	line "some rest."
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
