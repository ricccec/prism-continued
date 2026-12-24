OxalisGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

OxalisGym_Trainer_1:
	trainer EVENT_OXALIS_GYM_TRAINER_1, COOLTRAINERM, 1, .before_battle_text, .battle_won_text

	ctxt "Solo un bel bagno"
	line "di lava laverà la"
	cont "mia vergogna."
	done

.before_battle_text
	ctxt "<...>una recluta?"

	para "È uno scherzo?"

	para "Beh, sarà uno"
	line "spasso<...>"

	para "Per me!"
	done

.battle_won_text
	ctxt "Assurdo!"
	done

OxalisGym_Trainer_2:
	trainer EVENT_OXALIS_GYM_TRAINER_2, DELINQUENTM, 1, .before_battle_text, .battle_won_text

	ctxt "Pare che il caldo"
	line "non ti spaventi."

	para "Ma<...> saprai"
	line "reggere Josiah?"
	done

.before_battle_text
	ctxt "Che c'è?"

	para "Non sopporti la"
	line "lava fumante a @"
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld hl, .metric_text
	ret z
	ld hl, .imperial_text
	ret
.metric_text
	ctxt "700"
	line "gradi C?"
	done
.imperial_text
	ctxt "1,300"
	line "gradi F?"
	done

.battle_won_text
	ctxt "Gaaah!"
	done

OxalisGymGuide:
	checkflag ENGINE_PYREBADGE
	sif true
		jumptextfaceplayer .after_badge_text
	jumptextfaceplayer .before_badge_text

.before_badge_text
	ctxt "Salve! Stavo"
	line "aspettando il tuo"
	cont "arrivo."

	para "Il Prof. Ilk mi"
	line "ha chiesto di"
	cont "assisterti."

	para "Ti darò tutte le"
	line "dritte che ti"
	cont "servono!"

	para "Dunque, Josiah ha"
	line "#mon di Fuoco,"
	para "ma si capisce dal"
	line "paesaggio, no?"
	cont "Rovente!"

	para "I #mon d'Acqua"
	line "sono una buona"
	cont "scelta."

	para "Anche Roccia è"
	line "una scelta"
	cont "eccellente!"

	para "Se ti scotti"
	line "troppo spesso,"
	para "compra un Anti-"
	line "scottat. al"
	cont "Market."
	done

.after_badge_text
	ctxt "Ottimo lavoro!"

	para "Ma senza i miei"
	line "consigli non ce"
	para "l'avresti mai"
	line "fatta!"
	done

OxalisGymLeader:
	faceplayer
	checkflag ENGINE_PYREBADGE
	sif true
		jumptext .already_battled_text
	showtext .before_battle_text
	winlosstext .battle_won_text, 0
	loadtrainer JOSIAH, JOSIAH_GYM
	startbattle
	reloadmapafterbattle
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	setflag ENGINE_PYREBADGE
	setevent EVENT_ROUTE_73_GUARD
	setevent EVENT_LINK_OPEN
	writetext .before_giving_TM_text
	givetm TM_WILL_O_WISP + RECEIVED_TM
	jumptext .after_giving_TM_text

.before_battle_text
	ctxt "Bella."

	para "Sono Josiah."

	para "Yo, non ti"
	line "renderò la vita"
	cont "facile."

	para "Facciamo eruttare"
	line "questa lotta!"
	sdone

.battle_won_text
	ctxt "<...>Whoa!"

	para "Sei una bomba!"

	para "La mia Medaglia"
	line "è tua: meritata."
	done

.got_badge_text
	ctxt "<PLAYER> riceve"
	line "la Medaglia Rogo!"
	done

.before_giving_TM_text
	ctxt "La Medaglia Rogo"
	line "aumenta la"
	cont "potenza d'attacco."

	para "E ti fa usare"
	line "Flash fuori dalla"
	cont "lotta!"

	para "Mica male, eh!"

	para "Prendi anche"
	line "questo."
	sdone

.after_giving_TM_text
	ctxt "Yo, quella è una"
	line "MT, che vuol dire"
	para "tipo<...> uhm,"
	line "Macchina Tecnica?"
	cont "Sì, ecco."

	para "I tuoi #mon ci"
	line "imparano mosse, e"
	para "ha usi"
	line "illimitati!"

	para "Questa MT è"
	line "Fuocofatuo."

	para "Scotta il"
	line "nemico!"
	done

.already_battled_text
	ctxt "Quindi sì, la"
	line "Lega di Rijon"
	para "richiede otto"
	line "Medaglie, perciò<...>"

	para "Vai, bro,"
	line "prendile tutte."
	done

OxalisGym_MapEventHeader:: db 0, 0

.Warps: db 2
	warp_def 19, 15, 5, OXALIS_CITY
	warp_def 21, 2, 5, OXALIS_CITY

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 4
	person_event SPRITE_JOSIAH, 6, 27, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED + 8, PERSONTYPE_SCRIPT, 0, OxalisGymLeader, -1
	person_event SPRITE_YOUNGSTER, 9, 19, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 3, OxalisGym_Trainer_1, -1
	person_event SPRITE_DELINQUENTM, 10, 4, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 3, OxalisGym_Trainer_2, -1
	person_event SPRITE_GYM_GUY, 18, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, OxalisGymGuide, -1

