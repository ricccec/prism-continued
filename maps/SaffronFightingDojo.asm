SaffronFightingDojo_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaffronFightingDojo_Trainer_1:
	trainer EVENT_SAFFRON_FIGHTING_DOJO_TRAINER_1, BLACKBELT_T, 7, .before_battle_text, .battle_won_text

	ctxt "I lottatori più"
	line "forti del paese"
	cont "si allenano qui."
	done

.before_battle_text
	ctxt "Huuhah!"

	para "E tu da dove"
	line "verresti?"
	done

.battle_won_text
	ctxt "Cerchi il nostro"
	line "maestro, eh?"
	done

SaffronFightingDojo_Trainer_2:
	trainer EVENT_SAFFRON_FIGHTING_DOJO_TRAINER_2, BLACKBELT_T, 8, .before_battle_text, .battle_won_text

	ctxt "I colpi non ci"
	line "fanno paura, ma i"
	para "poteri psichici"
	line "ci terrorizzano!"
	done

.before_battle_text
	ctxt "Questo Dojo di"
	line "Lotta apparteneva"
	para "a Koichi dei"
	line "Superquattro!"

	para "Non ci"
	line "sottovalutare!"
	done

.battle_won_text
	ctxt "Maestro Koichi, ti"
	line "ho deluso!"
	done

SaffronFightingDojo_Trainer_3:
	trainer EVENT_SAFFRON_FIGHTING_DOJO_TRAINER_3, BLACKBELT_T, 9, .before_battle_text, .battle_won_text

	ctxt "Aspetta di vedere"
	line "il nostro maestro!"
	done

.before_battle_text
	ctxt "Preferisci far"
	line "parlare la bocca"
	cont "o i pugni?"
	done

.battle_won_text
	ctxt "Direi la seconda."
	done

SaffronFightingDojoMaster:
	faceplayer
	opentext
	checkevent EVENT_FIGHTING_DOJO_WIN
	sif false, then
		writetext .before_battle_text
		winlosstext .battle_won_text, 0
		setlasttalked 255
		writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
		loadtrainer BLACKBELT_T, 10
		startbattle
		reloadmapafterbattle
		playmapmusic
		opentext
		setevent EVENT_FIGHTING_DOJO_WIN
	sendif
	checkevent EVENT_FIGHTING_DOJO_GOT_ITEM
	sif true
		jumptext .already_battled_text
	writetext .earned_item_text
	verbosegiveitem BLACKBELT, 1
	sif false
		jumptext .no_room_for_item_text
	setevent EVENT_FIGHTING_DOJO_GOT_ITEM
	jumptext .received_item_text

.already_battled_text
	ctxt "Continua a farti"
	line "più forte, perché"
	para "anch'io non"
	line "smetterò mai di"
	cont "allenarmi!"
	done

.before_battle_text
	ctxt "Ehi!"

	para "Sono Kiyo, il Re"
	line "del Karate!"

	para "Discepolo numero"
	line "uno di Koichi!"

	para "Tu!"

	para "Si lotta!"

	para "Hwaaarggh!"
	sdone

.battle_won_text
	ctxt "Mi hai battuto!"

	para "Waaaarggh!"
	done

.earned_item_text
	ctxt "Sono a pezzi!"

	para "Questa cintura è"
	line "tutta tua!"
	sdone

.received_item_text
	ctxt "Renderà i tuoi"
	line "#mon di tipo"
	para "Lotta ancora più"
	line "potenti!"
	done

.no_room_for_item_text
	ctxt "Che sciocchezza,"
	line "fai un po' di"
	cont "spazio!"
	done

SaffronFightingDojo_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $f, $9, 1, SAFFRON_CITY
	warp_def $f, $a, 1, SAFFRON_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_BLACK_BELT, 10, 4, $9, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, SaffronFightingDojo_Trainer_1, -1
	person_event SPRITE_BLACK_BELT, 8, 7, $8, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, SaffronFightingDojo_Trainer_2, -1
	person_event SPRITE_BLACK_BELT, 6, 4, $9, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, SaffronFightingDojo_Trainer_3, -1
	person_event SPRITE_BLACK_BELT, 2, 6, $3, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, SaffronFightingDojoMaster, -1
