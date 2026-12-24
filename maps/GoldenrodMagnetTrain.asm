GoldenrodMagnetTrain_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

GoldenrodMagnetTrainEmployee:
	checkitem MAGNET_PASS
	sif false
		jumptext .no_pass_text
	farjump MagnetTrainScript

.no_pass_text
	ctxt "Salve."

	para "Purtroppo senza"
	line "Magnetopass non"
	para "puoi usare questa"
	line "stazione."

	para "Torna quando ne"
	line "avrai uno."
	done

GoldenrodMagnetTrainPresident:
	ctxt "Sono il Presidente"
	line "della ferrovia."

	para "Questo treno è più"
	line "veloce di ogni"
	para "#mon e ti porta"
	line "a Rijon o Naljo"
	cont "in un lampo!"

	para "Con un pass"
	line "speciale può"
	para "portarti anche a"
	line "Kanto."

	para "In futuro contiamo"
	line "di espanderci in"
	cont "altre regioni."
	done

GoldenrodMagnetTrain_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $11, $8, 5, GOLDENROD_CITY
	warp_def $11, $9, 6, GOLDENROD_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_OFFICER, 9, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, GoldenrodMagnetTrainEmployee, -1
	person_event SPRITE_GENTLEMAN, 14, 6, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodMagnetTrainPresident, -1
