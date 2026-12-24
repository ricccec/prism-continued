PhloxMart_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhloxMartNPC1:
	ctxt "Sai dove vendono"
	line "roba da sci da"
	cont "queste parti?"

	para "Nei paesi di"
	line "montagna vendono"
	para "tutti articoli per"
	line "l'inverno, no?"
	done

PhloxMartNPC2:
	ctxt "Lo sapevi?"

	para "Un tempo il"
	line "Repell. Max durava"
	cont "solo 250 passi."

	para "La versione da 300"
	line "passi è in vendita"
	cont "da poco."
	done

PhloxMart_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $6, 2, PHLOX_TOWN
	warp_def $7, $7, 2, PHLOX_TOWN

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_SUPER_NERD, 2, 11, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxMartNPC1, -1
	person_event SPRITE_TEACHER, 6, 1, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxMartNPC2, -1
	person_event SPRITE_CLERK, 3, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_MART, 0, MART_STANDARD, PHLOX_STANDARD_MART, -1
