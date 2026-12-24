OlcanIsle_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

OlcanIsleSeagallop:
	ctxt "Seagallop Ferry"
	nl   ""
	next "Spiacenti, ora"
	next "fuori servizio."
	done

OlcanIsleTritorch:
	ctxt "<UP> Monte Tritorch"
	done

OlcanIsleNPC1:
	ctxt "Rankor comprende"
	line "tutte le isole"
	para "tra Tunod e"
	line "Johto."

	para "Non sembrerà un"
	line "granché, ma hanno"
	para "una Lega tutta"
	line "loro e tanti"
	para "posti mozza-"
	line "fiato!"
	done

OlcanIsle_Trainer_1:
	trainer EVENT_OLCAN_ISLE_TRAINER_1, BLACKBELT_T, 12, .before_battle_text, .battle_won_text

	ctxt "Gli Allenatori di"
	line "Rankor sono in"
	para "media i più forti"
	line "del mondo."

	para "Preparati alla"
	line "sfida."
	done

.before_battle_text
	ctxt "Ehi, tu!"

	para "Hai appena messo"
	line "piede nella"
	cont "regione di Rankor."

	para "Vediamo quanto"
	line "vali."
	done

.battle_won_text
	ctxt "Vedo che non sei"
	line "una persona"
	cont "qualunque."
	done

OlcanIsle_Trainer_2:
	trainer EVENT_OLCAN_ISLE_TRAINER_2, HIKER, 16, .before_battle_text, .battle_won_text

	ctxt "Olcan Isle ospita"
	line "il Monte Tritorch,"
	cont "un vulcano attivo."

	para "Qui il clima è"
	line "quasi sempre"
	cont "caldissimo!"
	done

.before_battle_text
	ctxt "Tunod?"

	para "Spiacente, questa"
	line "isola fa parte"
	para "dell'arcipelago"
	line "di Rankor."
	done

.battle_won_text
	ctxt "Wow! Non sei un"
	line "semplice turista!"
	done

OlcanIsle_Trainer_3:
	trainer EVENT_OLCAN_ISLE_TRAINER_3, POKEMANIAC, 5, .before_battle_text, .battle_won_text

	ctxt "Rankor è come una"
	line "casa per gli"
	cont "Allenatori forti."

	para "Non lasceremo che"
	line "ce la portino"
	cont "via!"
	done

.before_battle_text
	ctxt "Tunod vuole"
	line "annettersi la"
	cont "nostra fiera"
	cont "Rankor!"

	para "Ma noi Allenatori"
	line "d'élite sapremo"
	para "opporci con ogni"
	line "mezzo!"
	done

.battle_won_text
	ctxt "Fantastico! Puoi"
	line "restare qui"
	cont "quanto vuoi."
	done

OlcanIsle_Trainer_4:
	trainer EVENT_OLCAN_ISLE_TRAINER_4, MINER, 6, .before_battle_text, .battle_won_text

	ctxt "Un masso è caduto"
	line "bloccando la via"
	cont "per il Tritorch."

	para "Molti sono usciti"
	line "per via aerea, ma"
	para "qualcuno è rimasto"
	line "lì dentro ad"
	cont "allenarsi."

	para "Gli Allenatori di"
	line "Rankor sono così."
	done

.before_battle_text
	ctxt "Spiacente, il"
	line "sentiero resterà"
	para "chiuso per un"
	line "bel po'."

	para "Che ne dici di"
	line "una lotta?"
	done

.battle_won_text
	ctxt "Fiuu<...> Questo"
	line "caldo è un vero"
	cont "supplizio."
	done

OlcanIsle_Trainer_5:
	trainer EVENT_OLCAN_ISLE_TRAINER_5, SWIMMERF, 15, .before_battle_text, .battle_won_text

	ctxt "L'acqua qui è"
	line "proprio calda!"

	para "Saputo del"
	line "traghetto fermo,"
	para "sono venuta fin"
	line "qui a nuoto per"
	para "una bella nuotata"
	line "senza turisti!"
	done

.before_battle_text
	ctxt "Ehilà!"

	para "Cosa ti porta su"
	line "quest'isola"
	cont "remota?"
	done

.battle_won_text
	ctxt "Vieni fin da"
	line "Naljo?"
	done

OlcanIsle_MapEventHeader:: db 0, 0

.Warps
	db 4
	warp_def 33, 42, 2, OLCAN_CHINE_ENTRANCE
	warp_def  9, 27, 1, OLCAN_POKECENTER
	warp_def 15,  8, 1, OLCAN_DOCK_EXIT
	warp_def 15,  9, 2, OLCAN_DOCK_EXIT

.CoordEvents
	db 0

.BGEvents
	db 3
	signpost  9, 28, SIGNPOST_JUMPSTD, pokecentersign
	signpost 16,  6, SIGNPOST_LOAD, OlcanIsleSeagallop
	signpost  6, 12, SIGNPOST_LOAD, OlcanIsleTritorch

.ObjectEvents
	db 8
	person_event SPRITE_BLACK_BELT, 26, 26, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 2, OlcanIsle_Trainer_1, -1
	person_event SPRITE_HIKER, 21, 32, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, OlcanIsle_Trainer_2, -1
	person_event SPRITE_POKEMANIAC,  9, 36, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, OlcanIsle_Trainer_3, -1
	person_event SPRITE_MINER,  8, 14, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, OlcanIsle_Trainer_4, -1
	person_event SPRITE_SWIMMER_GIRL, 32, 35, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, OlcanIsle_Trainer_5, -1
	person_event SPRITE_HIKER, 16, 26, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, OlcanIsleNPC1, -1
	person_event SPRITE_POKE_BALL, 14, 16, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, RARE_CANDY, EVENT_OLCAN_ISLE_ITEM_1
	person_event SPRITE_POKE_BALL, 31, 17, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, SAFE_GOGGLES, EVENT_OLCAN_ISLE_ITEM_2
