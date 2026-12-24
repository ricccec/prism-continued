Route48_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_NEWMAP, .set_bike_on

.set_bike_on
	setflag ENGINE_ALWAYS_ON_BIKE
	setflag ENGINE_DOWNHILL
	return

Route48HiddenItem:
	dw EVENT_ROUTE_48_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route48BorderSign:
	ctxt "Confine"
	next "Johto - Rijon"
	done

Route48IlexForestSign:
	ctxt "Ponte Rijoh"
	next "<UP> Bosco di Lecci"
	next "<DOWN> Percorso 49"
	done

Route48UphillSign:
	ctxt "Inizio salita!"
	done

Route48_Trainer_1:
	trainer EVENT_ROUTE_48_TRAINER_1, BIKER, 3, .before_battle_text, .battle_won_text

	ctxt "Perché farti"
	line "controllare dai"
	cont "media?"

	para "Ascolta quello che"
	line "dico io, non"
	cont "quello che dicono."
	done

.before_battle_text
	ctxt "Conformista!"
	done

.battle_won_text
	ctxt "Aaargh."
	done

Route48_Trainer_2:
	trainer EVENT_ROUTE_48_TRAINER_2, BIKER, 5, .before_battle_text, .battle_won_text

	ctxt "Troppa paura di"
	line "pedalare, eh?"
	done

.before_battle_text
	ctxt "Pedalare sul molo,"
	line "che sicurezza, eh?"
	done

.battle_won_text
	ctxt "Che fifone!"
	done

Route48_Trainer_3:
	trainer EVENT_ROUTE_48_TRAINER_3, BIKER, 4, .before_battle_text, .battle_won_text

	ctxt "Una volta la mia"
	line "bici è rotolata"
	cont "nella baia."

	para "Inutile dire che"
	line "ero furioso!"
	done

.before_battle_text
	ctxt "Ora faccio un po'"
	line "di sgommate su"
	cont "questo molo!"
	done

.battle_won_text
	ctxt "Mi sono bruciato."
	done

Route48_Trainer_4:
	trainer EVENT_ROUTE_48_TRAINER_4, BIKER, 6, .before_battle_text, .battle_won_text

	ctxt "I noiosi abitanti"
	line "di Azalina non"
	para "capiscono il mio"
	line "stile di vita"
	cont "selvaggio."
	done

.before_battle_text
	ctxt "Non mi lasciano"
	line "passare dalla"
	cont "porta per Johto."
	done

.battle_won_text
	ctxt "È perché sono"
	line "ostile!"
	done

Route48_Trainer_5:
	trainer EVENT_ROUTE_48_TRAINER_5, BIKER, 2, .before_battle_text, .battle_won_text

	ctxt "Continui a non"
	line "piacermi!"
	done

.before_battle_text
	ctxt "Non mi piaci, ma"
	line "lottiamo."
	done

.battle_won_text
	ctxt "Ora mi piaci"
	line "ancora meno."
	done

Route48_MapEventHeader:: db 0, 0

.Warps: db 0

.CoordEvents: db 0

.BGEvents: db 4
	signpost 51,  9, SIGNPOST_LOAD, Route48BorderSign
	signpost 87,  9, SIGNPOST_LOAD, Route48IlexForestSign
	signpost 141, 11, SIGNPOST_LOAD, Route48UphillSign
	signpost 25,  8, SIGNPOST_ITEM, Route48HiddenItem

.ObjectEvents: db 6
	person_event SPRITE_FRUIT_TREE, 98, 15, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_FRUITTREE, 0, CYAN_APRICORN_TREE_1, -1
	person_event SPRITE_BIKER, 91,  4, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, Route48_Trainer_1, -1
	person_event SPRITE_BIKER, 39,  5, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route48_Trainer_2, -1
	person_event SPRITE_BIKER, 63,  2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route48_Trainer_3, -1
	person_event SPRITE_BIKER, 19,  9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, Route48_Trainer_4, -1
	person_event SPRITE_BIKER, 119,  2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route48_Trainer_5, -1
