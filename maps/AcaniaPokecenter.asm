AcaniaPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AcaniaPokecenterNPC1:
	ctxt "Se surfi verso"
	line "est, arrivi nella"
	cont "regione di Rijon."

	para "Qualcuno ha fatto"
	line "un teletrasporto"
	para "che porta chi ha"
	line "tutte le Medaglie"
	para "di Naljo dritto"
	line "alla Lega Rijon!"

	para "Fico, no?"
	done

AcaniaPokecenterNPC2:
	ctxt "Io e i miei"
	line "#mon moriamo"
	cont "dalla voglia di"
	cont "tagliare il molo."

	para "Così Andre si"
	line "impressionerebbe,"
	cont "no<...>?"
	done

AcaniaPokecenterNPC3:
	ctxt "Il faro è ancora"
	line "in piena"
	cont "costruzione,"
	para "ma useranno la"
	line "forza dei #mon"
	para "Fuoco per"
	line "tenerlo acceso."

	para "Altrimenti andare"
	line "a est sarebbe"
	para "fin troppo"
	line "pericoloso."
	done

AcaniaPokecenter_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $4, 1, ACANIA_DOCKS
	warp_def $7, $5, 1, ACANIA_DOCKS
	warp_def $0, $7, 1, POKECENTER_BACKROOM

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_FISHER, 4, 5, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, AcaniaPokecenterNPC1, -1
	person_event SPRITE_BLACK_BELT, 6, 7, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, AcaniaPokecenterNPC2, -1
	person_event SPRITE_SUPER_NERD, 6, 0, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AcaniaPokecenterNPC3, -1
