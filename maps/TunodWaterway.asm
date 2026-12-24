TunodWaterway_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

TunodWaterwayHiddenItem:
	dw EVENT_TUNOD_WATERWAY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

TunodWaterway_Trainer_1:
	trainer EVENT_TUNOD_WATERWAY_TRAINER_1, SWIMMERM, 11, .before_battle_text, .battle_won_text

	ctxt "Ringrazia che oggi"
	line "c'è la tecnologia"
	para "per addomesticare"
	line "i #mon."
	done

.before_battle_text
	ctxt "Nuota con le tue"
	line "forze, come me!"
	done

.battle_won_text
	ctxt "Pensavo che i miei"
	line "#mon avessero"
	para "più energie senza"
	line "portarmi in"
	cont "giro<...>"
	done

TunodWaterway_Trainer_2:
	trainer EVENT_TUNOD_WATERWAY_TRAINER_2, SWIMMERF, 8, .before_battle_text, .battle_won_text

	ctxt "Perdiamo sempre"
	line "più privacy ogni"
	para "volta che il mondo"
	line "decide di farsi"
	cont "più piccolo."
	done

.before_battle_text
	ctxt "Questo era il mio"
	line "angolo segreto,"
	para "finché Southerly"
	line "non ha aperto quel"
	cont "passaggio<...>"
	done

.battle_won_text
	ctxt "Capisci ora perché"
	line "volevo questo"
	cont "posto tutto per"
	cont "me?"
	done

TunodWaterway_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 1
	warp_def  7,  4, 1, OLCAN_CHINE_ENTRANCE

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 12, 50, SIGNPOST_ITEM, TunodWaterwayHiddenItem

	;people-events
	db 3
	person_event SPRITE_FRUIT_TREE,  5, 38, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_FRUITTREE, 0, RAWST_TREE_1, -1
	person_event SPRITE_SWIMMER_GUY, 11, 41, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, TunodWaterway_Trainer_1, -1
	person_event SPRITE_SWIMMER_GIRL,  7, 60, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, TunodWaterway_Trainer_2, -1
