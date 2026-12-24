Route78_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route78HiddenItem:
	dw EVENT_ROUTE_78_HIDDENITEM_HYPER_POTION
	db HYPER_POTION

Route78DirectionsSign:
	stxt "<UP>  Phacelia City"
	next "<DOWN><LEFT> Rovine"
	next "<DOWN><RIGHT> Percorso 79"
	done

Route78IslandSign:
	signpostheader 7
	done

Route78NPC:
	ctxt "Se non puoi"
	line "attraversare"
	para "l'acqua, ti resta"
	line "solo tornare alla"
	para "cava e poi andare"
	line "a est."
	done

Route78_Trainer_1:
	trainer EVENT_ROUTE_78_TRAINER_1, SWIMMERM, 3, .before_battle_text, .battle_won_text

	ctxt "Questo percorso dà"
	line "il meglio al"
	cont "tramonto<...>"
	done

.before_battle_text
	ctxt "Galleggiare nella"
	line "cala è il massimo."

	para "Certe ragazze"
	line "trovano il posto"
	cont "assai romantico."
	done

.battle_won_text
	text "Mannaggia."
	done

Route78_Trainer_2:
	trainer EVENT_ROUTE_78_TRAINER_2, SWIMMERM, 4, .before_battle_text, .battle_won_text

	ctxt "Se solo qualcuno"
	line "avesse il coraggio"
	para "di esplorare a"
	line "fondo le rovine<...>"

	para "Chissà quante"
	line "scoperte proprio"
	para "sotto i nostri"
	line "piedi!"
	done

.before_battle_text
	ctxt "Le rovine celano"
	line "molti misteri."

	para "Così dicono."
	done

.battle_won_text
	ctxt "E va bene."

	para "Esplorerò la zona"
	line "da me."
	done

Route78_Trainer_3:
	trainer EVENT_ROUTE_78_TRAINER_3, SWIMMERF, 3, .before_battle_text, .battle_won_text

	ctxt "Vorrei immergermi"
	line "e vedere tutti"
	para "quei #mon"
	line "d'acqua carini!"
	done

.before_battle_text
	ctxt "I #mon di qui"
	line "sono bellissimi."
	done

.battle_won_text
	ctxt "Ammira la loro"
	line "bellezza interiore"
	para "non le doti di"
	line "combattimento."
	done

Route78_Trainer_4:
	trainer EVENT_ROUTE_78_TRAINER_4, SWIMMERF, 4, .before_battle_text, .battle_won_text

	ctxt "Quando usi Surf"
	line "sul tuo #mon,"
	para "pensa a come si"
	line "sente davvero."

	para "Non vorrai mica"
	line "rompere un caro"
	cont "amico, no?"
	done

.before_battle_text
	ctxt "La mia tavola si è"
	line "rotta<...> di nuovo!"

	para "Ora niente surf!"
	done

.battle_won_text
	ctxt "Hai girato il"
	line "coltello nella"
	cont "piaga."

	para "Ma chi ti credi"
	line "di essere<...>?"
	done

Route78Guard:
	faceplayer
	opentext
	writetext .require_ID_text
	checkitem FAKE_ID
	sif false
		jumptext .no_ID_text
	setevent EVENT_NALJO_ID_GUARD
	writetext .ID_shown_text
	closetext
	playsound SFX_ENTER_DOOR
	applymovement 10, .enter_cave
	disappear 10
	end

.enter_cave
	step_up
	step_end

.require_ID_text
	ctxt "Non entra nessuno"
	line "senza un documento"
	cont "di Naljo valido."
	sdone

.ID_shown_text
	ctxt "Grazie per avermi"
	line "mostrato il"
	cont "documento."

	para "Ora puoi visitare"
	line "l'isola."

	para "È la tua prima"
	line "visita?"

	para "Beh, a Saxifrage"
	line "rinchiudiamo chi"
	para "commette crimini:"
	line "i criminali!"

	para "Puoi guardarli,"
	line "ma per favore non"
	cont "dar loro cibo."

	para "In fondo è come"
	line "uno zoo, ma con"
	cont "meno diritti."
	sdone

.no_ID_text
	ctxt "Non ce l'hai?"

	para "Fortuna che sono"
	line "gentile coi"
	cont "minorenni."

	para "Altrimenti ti"
	line "arresterei"
	cont "su due piedi."
	done

Route78_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 5, 10, 2, PHACELIA_WEST_EXIT
	warp_def 21, 4, 1, RUINS_ENTRY
	warp_def 21, 14, 1, ROUTE_78_EAST_EXIT

.CoordEvents: db 0

.BGEvents: db 3
	signpost 8, 12, SIGNPOST_LOAD, Route78DirectionsSign
	signpost 11, 18, SIGNPOST_ITEM, Route78HiddenItem
	signpost 8, 8, SIGNPOST_LOAD, Route78IslandSign

.ObjectEvents: db 9
	person_event SPRITE_SWIMMER_GUY, 15, 9, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 3, Route78_Trainer_1, -1
	person_event SPRITE_SWIMMER_GUY, 22, 7, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 4, Route78_Trainer_2, -1
	person_event SPRITE_SWIMMER_GIRL, 20, 9, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, 8, PERSONTYPE_GENERICTRAINER, 2, Route78_Trainer_3, -1
	person_event SPRITE_SWIMMER_GIRL, 25, 12, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, 8, PERSONTYPE_GENERICTRAINER, 3, Route78_Trainer_4, -1
	person_event SPRITE_ROCK, 13, 4, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_LASS, 6, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, Route78NPC, -1
	person_event SPRITE_POKE_BALL, 15, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_DIG, 0, EVENT_ROUTE_78_TM28
	person_event SPRITE_POKE_BALL, 32, 15, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_NOISE_PULSE, 0, EVENT_ROUTE_78_TM78
	person_event SPRITE_OFFICER, 22, 14, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, Route78Guard, EVENT_NALJO_ID_GUARD
