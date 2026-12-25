MtEmber_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MtEmberMoltres:
	faceplayer
	opentext
	writetext .cry_text
	cry MOLTRES
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	writecode VAR_EVENTMONRESPAWN, EVENTMONRESPAWN_MOLTRES
	loadwildmon MOLTRES, 50
	startbattle
	reloadmapafterbattle
	setevent EVENT_MOLTRES
	disappear 2
	end

.cry_text
	ctxt "Gyaoo!!!"
	done

MtEmber_Trainer_1:
	trainer EVENT_MT_EMBER_TRAINER_1, MINER, 3, .before_battle_text, .battle_won_text

	ctxt "La roccia lavica"
	line "di questa zona è"
	para "ricca di minerali"
	line "rari."

	para "Mi scaverò una"
	line "fortuna in un"
	cont "lampo!"
	done

.before_battle_text
	ctxt "Uff, che turno"
	line "lungo."

	para "Ti va una pausa?"
	done

.battle_won_text
	ctxt "Vabbè, torno al"
	line "lavoro."
	done

MtEmber_Trainer_2:
	trainer EVENT_MT_EMBER_TRAINER_2, PICNICKER, 8, .before_battle_text, .battle_won_text

	ctxt "Il governo ha"
	line "appena tolto a"
	para "questo posto la"
	line "tutela ambientale."

	para "Ti prego, non"
	line "scavare qui."
	done

.before_battle_text
	ctxt "Fermati subito!"
	done

.battle_won_text
	ctxt "Ti prego<...>"
	line "ascoltami."
	done

MtEmber_Trainer_3:
	trainer EVENT_MT_EMBER_TRAINER_3, MINER, 4, .before_battle_text, .battle_won_text

	ctxt "Questo è il mio"
	line "filone."

	para "Trovatene uno"
	line "tuo!"
	done

.before_battle_text
	ctxt "Si può sapere che"
	line "combini?"
	done

.battle_won_text
	ctxt "Che sfacciataggine"
	line "incredibile!"
	done

MtEmber_Trainer_4:
	trainer EVENT_MT_EMBER_TRAINER_4, BIRD_KEEPER, 9, .before_battle_text, .battle_won_text

	ctxt "Come fai a"
	line "giustificare le"
	cont "tue azioni?"

	para "Stai distruggendo"
	line "il futuro dei"
	cont "tuoi figli!"

	para "L'equilibrio"
	line "naturale non"
	para "significa niente"
	line "per te?"
	done

.before_battle_text
	ctxt "Non ti lascerò"
	line "distruggere il"
	para "nostro splendido"
	line "pianeta!"
	done

.battle_won_text
	ctxt "Parlare con te non"
	line "serve a niente."
	done

MtEmber_Trainer_5:
	trainer EVENT_MT_EMBER_TRAINER_5, MINER, 5, .before_battle_text, .battle_won_text

	ctxt "E poi, ovviamente,"
	line "ho questo dolore"
	para "terribile a tutto"
	line "il fianco"
	cont "sinistro."
	done

.before_battle_text
	ctxt "Devi sapere che mi"
	line "sento molto"
	cont "depresso<...>"
	done

.battle_won_text
	ctxt "Perché smettere"
	line "ora, proprio sul"
	cont "più brutto?"
	done

MtEmber_Trainer_6:
	trainer EVENT_MT_EMBER_TRAINER_6, OFFICER, 8, .before_battle_text, .battle_won_text

	ctxt "Scavare in questa"
	line "zona è del tutto"
	cont "legale."

	para "Se ai fanatici"
	line "verdi non va bene,"
	para "votino qualcun"
	line "altro."
	done

.before_battle_text
	ctxt "Alt!"

	para "Basta con voi"
	line "ecoattivisti che"
	para "piantate grane nel"
	line "mio settore!"
	done

.battle_won_text
	ctxt "Un attimo: non sei"
	line "qui per protesta?"
	done

MtEmber_NPC_1:
	ctxt "Questo è il luogo"
	line "di riposo della"
	cont "grande fenice."

	para "Si dice che appaia"
	line "solo ai puri di"
	cont "spirito."

	para "E che viaggi al"
	line "loro fianco finché"
	para "non lasciano"
	line "questo mondo."

	para "E dopo, apparirà"
	line "di nuovo."

	para "È la via della"
	line "reincarnazione."
	done

MtEmber_NPC_2:
	ctxt "Cerco di"
	line "protestare in modo"
	cont "pacifico."

	para "I miei #mon non"
	line "devono soffrire"
	para "per l'arroganza"
	line "dell'uomo."

	para "Pensa a loro,"
	line "prima di usare il"
	cont "piccone."
	done

MtEmber_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 21, 6, 2, MT_EMBER_ROOM_1
	warp_def 15, 30, 1, MT_EMBER_ROOM_2

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 13
	person_event SPRITE_MOLTRES, 4, 31, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, MtEmberMoltres, EVENT_MOLTRES
	person_event SPRITE_POKE_BALL, 4, 8, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 3, ULTRA_BALL, EVENT_MT_EMBER_ITEM_ULTRA_BALLS
	person_event SPRITE_POKE_BALL, 34, 34, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, MOON_STONE, EVENT_MT_EMBER_ITEM_MOON_STONE
	person_event SPRITE_POKE_BALL, 16, 45, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_ANCIENTPOWER, 0, EVENT_MT_EMBER_TM_ANCIENTPOWER
	person_event SPRITE_MINER, 30, 12, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, MtEmber_Trainer_1, -1
	person_event SPRITE_PICNICKER, 19, 27, SPRITEMOVEDATA_STANDING_LEFT, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 5, MtEmber_Trainer_2, -1
	person_event SPRITE_MINER, 24, 20, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, MtEmber_Trainer_3, -1
	person_event SPRITE_BIRDKEEPER, 37, 16, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, MtEmber_Trainer_4, -1
	person_event SPRITE_MINER, 38, 29, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, MtEmber_Trainer_5, -1
	person_event SPRITE_OFFICER, 42, 12, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, MtEmber_Trainer_6, -1
	person_event SPRITE_SAGE, 11, 22, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MtEmber_NPC_1, -1
	person_event SPRITE_TWIN, 33, 22, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, MtEmber_NPC_2, -1
	person_event SPRITE_POKE_BALL, 26, 12, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 5, MINING_PICK, EVENT_MT_EMBER_ITEM_MINING_PICKS
