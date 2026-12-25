PhaceliaMart_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhaceliaMartNPC1:
	ctxt "A che ci servono"
	line "tutte queste"
	cont "città?"

	para "A me piace la"
	line "campagna"
	cont "tranquilla."

	para "Un vecchio come"
	line "me non regge"
	para "altro stress, ma"
	line "i rumori del"
	para "cantiere mi"
	line "svegliano sempre."
	done

PhaceliaMartNPC2:
	ctxt "Andre è una"
	line "bestia!"

	para "Ha aperto una"
	line "Palestra qui"
	para "prima che costru-"
	line "issero la città."

	para "Una Palestra in"
	line "una grotta, ti"
	cont "rendi conto?"
	done

PhaceliaMart_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $6, 5, PHACELIA_CITY
	warp_def $7, $7, 5, PHACELIA_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_CLERK, 3, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_MART, 0, MART_STANDARD, PHACELIA_STANDARD_MART, -1
	person_event SPRITE_GRAMPS, 6, 11, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhaceliaMartNPC1, -1
	person_event SPRITE_BLACK_BELT, 2, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhaceliaMartNPC2, -1
