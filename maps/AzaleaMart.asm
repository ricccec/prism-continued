AzaleaMart_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AzaleaMartNPC1:
	ctxt "Kurt voleva"
	line "rifornire il"
	para "Market con le"
	line "sue Ball"
	cont "speciali."

	para "Col suo ritiro,"
	line "non se ne farà"
	cont "più niente<...>"
	done

AzaleaMartNPC2:
	ctxt "I prototipi delle"
	line "Ball di Kurt"
	para "avevano qualche"
	line "problema."

	para "Le Love Ball"
	line "prendevano i"
	para "#mon dello"
	line "stesso sesso, e"
	para "le Rapid Ball"
	line "funzionavano solo"
	para "su tre specie"
	line "diverse."

	para "Per fortuna li"
	line "hanno sistemati!"
	done

AzaleaMart_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $6, 6, AZALEA_TOWN
	warp_def $7, $7, 6, AZALEA_TOWN

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_CLERK, 3, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_MART, 0, MART_STANDARD, AZALEA_STANDARD_MART, -1
	person_event SPRITE_YOUNGSTER, 6, 12, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaMartNPC1, -1
	person_event SPRITE_ROCKER, 2, 1, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, AzaleaMartNPC2, -1
