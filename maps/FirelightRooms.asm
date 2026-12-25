FirelightRooms_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

FirelightRooms_Trainer_1:
	trainer EVENT_FIRELIGHT_ROOMS_TRAINER_1, DELINQUENTM, 2, .before_battle_text, .battle_won_text

	ctxt "Se solo facessero"
	line "scarpe per"
	para "camminare sulla"
	line "lava<...>"

	para "Sarebbero"
	line "stilosissime!"
	done

.before_battle_text
	ctxt "Pare che la marea"
	line "di lava arrivi"
	para "fino a dove siamo"
	line "adesso!"

	para "Qui si vive sul"
	line "filo del rasoio!"
	done

.battle_won_text
	ctxt "Accidenti."
	done

FirelightRooms_Trainer_2:
	trainer EVENT_FIRELIGHT_ROOMS_TRAINER_2, DELINQUENTF, 1, .before_battle_text, .battle_won_text

	ctxt "Sto sudando<...>"

	para "Per i motivi"
	line "sbagliati!"
	done

.before_battle_text
	ctxt "Qui c'è troppa"
	line "umidità: mi rovina"
	cont "lo stile!"
	done

.battle_won_text
	ctxt "Eee<...> ora sudo"
	line "ufficialmente."
	done

FirelightRooms_Trainer_3:
	trainer EVENT_FIRELIGHT_ROOMS_TRAINER_3, COOLTRAINERM, 3, .before_battle_text, .battle_won_text

	ctxt "Ma se mi chiamassi"
	line "sfigato<...>"

	para "La gente mi"
	line "crederebbe"
	cont "sfigato!"
	done

.before_battle_text
	ctxt "Mettersi <``>cool<''>"
	line "nel soprannome<...>"
	para "ti sembra da"
	line "arroganti?"

	para "Macché!"
	done

.battle_won_text
	ctxt "È ironico, in"
	line "realtà."

	para "Il che è cool<...>"

	para "<...>giusto?"
	done

FirelightRooms_Trainer_4:
	trainer EVENT_FIRELIGHT_ROOMS_TRAINER_4, FIREBREATHER, 2, .before_battle_text, .battle_won_text

	ctxt "A me e al mio"
	line "Magmar piace"
	para "gareggiare a chi"
	line "sputa più fuoco!"

	para "Mi ci sono voluti"
	line "anni per stargli"
	cont "dietro."
	done

.before_battle_text
	ctxt "Qui non c'è nulla"
	line "da bruciare: è il"
	para "posto perfetto per"
	line "allenarsi!"
	done

.battle_won_text
	ctxt "Beh, non era"
	line "proprio come"
	cont "volevo."
	done

FirelightRooms_Trainer_5:
	trainer EVENT_FIRELIGHT_ROOMS_TRAINER_5, FIREBREATHER, 3, .before_battle_text, .battle_won_text

	ctxt "In fondo, chi è"
	line "che costruisce un"
	para "parco sopra un"
	line "vulcano?"
	done

.before_battle_text
	ctxt "Mi hanno cacciato"
	line "dal parco."

	para "Lì non mi lasciano"
	line "esibirmi a sputare"
	cont "fuoco."
	done

.battle_won_text
	text "Uffa."
	done

FirelightRooms_Trainer_6:
	trainer EVENT_FIRELIGHT_ROOMS_TRAINER_6, COOLTRAINERF, 2, .before_battle_text, .battle_won_text

	ctxt "A sud-ovest di qui"
	line "c'è un posto"
	cont "freddissimo."

	para "Questa regione ha"
	line "una geografia"
	cont "interessante."
	done

.before_battle_text
	ctxt "Dicono che questo"
	line "sia un posto cool"
	cont "per allenarsi."
	done

.battle_won_text
	ctxt "<``>Cool<''> in senso"
	line "figurato, non di"
	cont "temperatura."
	done

FirelightRooms_MapEventHeader:: db 0, 0

.Warps
	db 9
	warp_def 43, 33, 1, FIRELIGHT_PALLETPATH_B1F
	warp_def 33, 5, 1, FIRELIGHT_MINECART
	warp_def 49, 17, 2, FIRELIGHT_F1
	warp_def 7, 7, 8, FIRELIGHT_ROOMS
	warp_def 21, 25, 9, FIRELIGHT_ROOMS
	warp_def 51, 7, 1, FIRELIGHT_GROUDON
	warp_def 5, 47, 2, FIRELIGHT_ITEMROOM
	warp_def 37, 47, 4, FIRELIGHT_ROOMS
	warp_def 55, 53, 5, FIRELIGHT_ROOMS

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 9
	person_event SPRITE_POKE_BALL, 25, 9, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_SUNNY_DAY, 0, EVENT_FIRELIGHT_ROOMS_TM
	person_event SPRITE_POKE_BALL, 19, 32, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, BLACKGLASSES, EVENT_FIRELIGHT_ROOMS_ITEM_BLACKGLASSES
	person_event SPRITE_POKE_BALL, 53, 33, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, ELIXIR, EVENT_FIRELIGHT_ROOMS_ITEM_ELIXIR
	person_event SPRITE_DELINQUENTM, 44, 26, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 3, FirelightRooms_Trainer_1, -1
	person_event SPRITE_DELINQUENTF, 55, 37, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, FirelightRooms_Trainer_2, -1
	person_event SPRITE_YOUNGSTER, 29, 28, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 4, FirelightRooms_Trainer_3, -1
	person_event SPRITE_FISHER, 4, 32, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, FirelightRooms_Trainer_4, -1
	person_event SPRITE_FISHER, 13, 49, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 3, FirelightRooms_Trainer_5, -1
	person_event SPRITE_COOLTRAINER_F, 28, 48, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, FirelightRooms_Trainer_6, -1
