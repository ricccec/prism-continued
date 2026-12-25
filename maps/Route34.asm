Route34_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route34DirectionsSign:
	ctxt "<UP> Fiordoropoli"
	next "<DOWN> Bosco di Lecci"
	next "<DOWN><RIGHT>Azalina"
	done

Route34EmptyHouseSign:
	ctxt "Venduta"

	para "Pare che non ci"
	line "abiti ancora"
	cont "nessuno<...>"
	done

Route34ApricornAdSign:
	signpostheader 1
	ctxt "Gli Allenatori di"
	nl   "talento si fanno"
	nl   "le # Ball!"

	next "Cerca in giro per"
	nl   "Rijon gli alberi"
	nl   "di Ghicocche."
	done

Route34_Trainer_1:
	trainer EVENT_ROUTE_34_TRAINER_1, COOLTRAINERF, 5, .before_battle_text, .battle_won_text

	ctxt "Non mi arrendo"
	line "solo perché un"
	para "Allenatore forte"
	line "mi ha battuta!"
	done

.before_battle_text
	ctxt "Sei tu il Campione"
	line "di Rijon?"

	para "Fai una lotta di"
	line "allenamento con"
	cont "me."
	done

.battle_won_text
	ctxt "Non vinco mai!"
	done

Route34_Trainer_2:
	trainer EVENT_ROUTE_34_TRAINER_2, BIRD_KEEPER, 10, .before_battle_text, .battle_won_text

	ctxt "Devo continuare"
	line "a provarci."

	para "Dopotutto, una"
	line "vita senza errori"
	para "è una vita senza"
	line "esperienza."
	done

.before_battle_text
	ctxt "Mi sono diplomato"
	line "primo del corso!"

	para "Il corso era"
	line "#mon!"
	done

.battle_won_text
	ctxt "Non sarò il"
	line "migliore, ma mi"
	cont "diverto a lottare!"
	done

Route34_Trainer_3:
	trainer EVENT_ROUTE_34_TRAINER_3, POKEFANM, 3, .before_battle_text, .battle_won_text

	ctxt "Mai mollare,"
	line "yeah, yeah!"
	done

.before_battle_text
	ctxt "Allenati sempre,"
	line "yeah, yeah!"
	done

.battle_won_text
	ctxt "Provaci ancora,"
	line "yeah, yeah!"
	done

Route34NPC1:
	ctxt "Ehi, tu."

	para "Che posto è"
	line "questo, chiedi?"

	para "Una mega Miltank"
	line "da mungere soldi,"
	cont "ecco cosa!"

	para "La coppia che"
	line "possedeva il posto"
	para "l'ha abbandonato"
	line "dopo il terremoto."

	para "Io l'ho<...> acquisito"
	line "e rivenduto a un"
	para "investitore della"
	line "regione di Onwa"
	para "per un bel"
	line "gruzzolo."

	para "Questo disastro si"
	line "sta rivelando"
	cont "molto redditizio!"
	done

Route34_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $25, $d, 3, ROUTE_34_GATE
	warp_def $25, $e, 4, ROUTE_34_GATE

	;xy triggers
	db 0

	;signposts
	db 3
	signpost 6, 12, SIGNPOST_LOAD, Route34DirectionsSign
	signpost 13, 10, SIGNPOST_TEXT, Route34EmptyHouseSign
	signpost 33, 13, SIGNPOST_LOAD, Route34ApricornAdSign

	;people-events
	db 5
	person_event SPRITE_POKE_BALL, 48, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PP_UP, EVENT_ROUTE_34_ITEM_PP_UP
	person_event SPRITE_COOLTRAINER_F, 22, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route34_Trainer_1, -1
	person_event SPRITE_BIRDKEEPER, 10, 9, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route34_Trainer_2, -1
	person_event SPRITE_POKEFAN_M, 27, 19, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route34_Trainer_3, -1
	person_event SPRITE_FISHER, 16, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, Route34NPC1, -1
