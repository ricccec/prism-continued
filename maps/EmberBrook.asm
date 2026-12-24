EmberBrook_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

EmberBrookDirectionsSignEast:
	ctxt "<LEFT> Percorso 67"
	next "<RIGHT> Isole Sevii"
	next "  via M. Braciere"
	done

EmberBrookDirectionsSignWest:
	ctxt "<UP> Monte Braciere"
	next "<LEFT> Confine Rijon"
	next "  (Percorso 67)"
	done

EmberBrook_Trainer_1:
	trainer EVENT_EMBER_BROOK_TRAINER_1, SWIMMERF, 12, .before_battle_text, .battle_won_text

	ctxt "A est c'è il"
	line "Monte Braciere."

	para "È un vulcano"
	line "attivo che sputa"
	para "questi rocconi"
	line "nell'oceano."

	para "Ottimi per"
	line "allenarsi a"
	para "nuotare, ma non"
	line "per i novellini."
	done

.before_battle_text
	ctxt "Sai dove ti"
	line "trovi?"
	done

.battle_won_text
	ctxt "Io ti avevo"
	line "avvisato."
	done

EmberBrook_Trainer_2:
	trainer EVENT_EMBER_BROOK_TRAINER_2, SWIMMERF, 13, .before_battle_text, .battle_won_text

	ctxt "A volte vorrei"
	line "galleggiare qui"
	para "per sempre e"
	line "scordare tutti i"
	cont "miei problemi<...>"

	para "La vita è così"
	line "crudele<...>"
	done

.before_battle_text
	ctxt "Questo è il punto"
	line "più calmo di"
	cont "Ember Brook."

	para "Ti va un tuffo?"
	done

.battle_won_text
	ctxt "Hm<...>?"

	para "Scusa, mi ero"
	line "distratta con la"
	cont "corrente<...>"
	done

EmberBrook_Trainer_3:
	trainer EVENT_EMBER_BROOK_TRAINER_3, SWIMMERF, 14, .before_battle_text, .battle_won_text

	ctxt "Non si direbbe,"
	line "ma prima di"
	para "nuotare facevo"
	line "il pescatore."

	para "La scienza medica"
	line "fa miracoli,"
	cont "non trovi?"
	done

.before_battle_text
	ctxt "Ti ho preso nella"
	line "mia rete!"
	done

.battle_won_text
	ctxt "Ahi! Mi hai"
	line "pescato tu!"
	done

EmberBrook_Trainer_4:
	trainer EVENT_EMBER_BROOK_TRAINER_4, TWINS, 3, .before_battle_text, .battle_won_text

	ctxt "Sal: Temo che"
	line "questa"
	para "conversazione non"
	line "abbia più scopo."

	para "Addio."
	done

.before_battle_text
	ctxt "Sal: Vuoi"
	line "superarci?"

	para "Mi spiace, temo"
	line "di non poterlo"
	cont "permettere<...>"
	done

.battle_won_text
	ctxt "Basta, basta<...>"
	done

EmberBrook_Trainer_4_OtherTwin:
	trainer EVENT_EMBER_BROOK_TRAINER_4, TWINS, 3, .before_battle_text, .battle_won_text

	ctxt "Daisy: Niente"
	line "sfugge a mia"
	cont "sorella!"

	para "Anche se lei è un"
	line "po' strana."

	para "Continua a"
	line "cantarmi canzoni."
	cont "Che scocciatura."
	done

.before_battle_text
	ctxt "Daisy: Ops!"

	para "Volevi passare di"
	line "nascosto?"
	done

.battle_won_text
	ctxt "Daisy: Oh, no!"

	para "Nascondevi bene"
	line "il tuo talento."
	done

EmberBrook_Trainer_5:
	trainer EVENT_EMBER_BROOK_TRAINER_5, CHEERLEADER, 3, .before_battle_text, .battle_won_text

	ctxt "Vengo da"
	line "Primisola, è il"
	para "mio primo viaggio"
	line "all'estero."

	para "Mi avevano detto"
	line "che a Rijon ci si"
	para "saluta con una"
	line "lotta #mon."

	para "Vedi quanto ne so."
	done

.before_battle_text
	ctxt "Oh, finalmente!"
	line "Una faccia amica!"

	para "È così che ci si"
	line "saluta a Rijon?"
	done

.battle_won_text
	ctxt "Uffa, che"
	line "stupidata<...>"
	done

EmberBrook_Trainer_6:
	trainer EVENT_EMBER_BROOK_TRAINER_6, BURGLAR, 3, .before_battle_text, .battle_won_text

	ctxt "Un mio socio mi ha"
	line "detto che in quel"
	para "monte ci sono"
	line "gioielli di"
	cont "valore."

	para "Ma è tutto sepolto"
	line "nella roccia, e io"
	cont "non sono minatore!"
	done

.before_battle_text
	ctxt "Mani in alto!"
	line "Questa è una"
	cont "rapina!"
	done

.battle_won_text
	ctxt "Aiuto! Polizia!"
	done

EmberBrook_Trainer_7:
	trainer EVENT_EMBER_BROOK_TRAINER_7, PICNICKER, 9, .before_battle_text, .battle_won_text

	ctxt "<...>"

	para "Oh, quindi non"
	line "sei un tipo"
	cont "losco."

	para "Scusami tanto."

	para "Mi sono un po'"
	line "persa, e qui c'è"
	para "gente davvero"
	line "strana."

	para "Non preoccuparti:"
	line "ritroverò presto"
	cont "la strada."
	done

.before_battle_text
	ctxt "Iiih!"

	para "Non avvicinarti!"
	done

.battle_won_text
	ctxt "Oh, santo cielo!"
	done

EmberBrook_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $8, $6, 3, EMBER_BROOK_GATE
	warp_def $9, $6, 4, EMBER_BROOK_GATE
	warp_def $7, $31, 1, MT_EMBER_ENTRANCE

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost  9,  9, SIGNPOST_LOAD, EmberBrookDirectionsSignEast
	signpost  8, 48, SIGNPOST_LOAD, EmberBrookDirectionsSignWest

.ObjectEvents
	db 10
	person_event SPRITE_POKE_BALL, 13,  6, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 2, ULTRA_BALL, EVENT_EMBER_BROOK_ITEM_ULTRA_BALLS
	person_event SPRITE_POKE_BALL,  8, 40, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, DAMP_ROCK, EVENT_EMBER_BROOK_ITEM_DAMP_ROCK
	person_event SPRITE_SWIMMER_GIRL, 10, 13, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 3, EmberBrook_Trainer_1, -1
	person_event SPRITE_SWIMMER_GIRL, 11, 23, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_GENERICTRAINER, 4, EmberBrook_Trainer_2, -1
	person_event SPRITE_SWIMMER_GIRL,  6, 44, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, EmberBrook_Trainer_3, -1
	person_event SPRITE_TWIN, 15, 42, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, EmberBrook_Trainer_4, -1
	person_event SPRITE_TWIN, 15, 43, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, EmberBrook_Trainer_4_OtherTwin, -1
	person_event SPRITE_CHEERLEADER, 12, 31, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 1, EmberBrook_Trainer_5, -1
	person_event SPRITE_BURGLAR,  5, 27, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, EmberBrook_Trainer_6, -1
	person_event SPRITE_PICNICKER,  4, 35, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 1, EmberBrook_Trainer_7, -1
