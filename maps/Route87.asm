Route87_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route87DirectionsSign:
	ctxt "<UP>  Canale Tunod"
	next "<UP><UP> Southerly City"
	next "<DOWN>  Laurel City"
	done

Route87IslandSign:
	signpostheader 5
	done

Route87_Trainer_1:
	trainer EVENT_ROUTE_87_TRAINER_1, SWIMMERM, 9, .before_battle_text, .battle_won_text

	ctxt "Fai sempre"
	line "stretching prima"
	para "di nuotare lungo"
	line "canali così"
	cont "lunghi."

	para "Io lo faccio"
	line "davanti alle"
	cont "ragazze!"
	done

.before_battle_text
	ctxt "Questo canale è"
	line "lungo."

	para "I tuoi #mon"
	line "si preparino a un"
	para "bell'allenamento"
	line "intensivo!"
	done

.battle_won_text
	ctxt "Troppo intenso"
	line "per me!"
	done

Route87_Trainer_2:
	trainer EVENT_ROUTE_87_TRAINER_2, SWIMMERF, 7, .before_battle_text, .battle_won_text

	ctxt "Hai sfogato 3"
	line "anni di rabbia"
	cont "repressa."
	done

.before_battle_text
	ctxt "È l'ora di una"
	line "lotta tranquilla,"
	para "cullati dal dolce"
	line "moto delle onde."
	done

.battle_won_text
	ctxt "Datti una"
	line "calmata."
	done

Route87_Trainer_3:
	trainer EVENT_ROUTE_87_TRAINER_3, SWIMMERM, 10, .before_battle_text, .battle_won_text

	ctxt "Alla fine il mio"
	line "volo è partito"
	para "con 4 ore di"
	line "ritardo."

	para "Mi sono alzato"
	line "prima dell'alba"
	cont "per niente!"
	done

.before_battle_text
	ctxt "L'aeroporto più"
	line "vicino a Naljo è"
	para "quello di"
	line "Southerly, e per"
	para "arrivarci bisogna"
	line "nuotare un sacco!"
	done

.battle_won_text
	ctxt "Beh, mi sa che il"
	line "resto della strada"
	cont "lo farò a nuoto."
	done

Route87_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 1
	warp_def $37, $a, 16, MAGIKARP_CAVERNS_MAIN

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 48, 12, SIGNPOST_LOAD, Route87DirectionsSign
	signpost 53,  8, SIGNPOST_LOAD, Route87IslandSign

	;people-events
	db 3
	person_event SPRITE_SWIMMER_GUY, 40, 5, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route87_Trainer_1, -1
	person_event SPRITE_SWIMMER_GIRL, 23, 4, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route87_Trainer_2, -1
	person_event SPRITE_SWIMMER_GUY, 12, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, Route87_Trainer_3, -1
