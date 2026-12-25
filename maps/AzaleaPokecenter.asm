AzaleaPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AzaleaPokecenterNPC1:
	ctxt "Non voglio"
	line "disturbare le"
	para "scelte della"
	line "terra."

	para "Come col sisma di"
	line "qualche anno fa,"
	para "la via si aprirà"
	line "da sola, quando"
	cont "lo vorrà."
	done

AzaleaPokecenterNPC2:
	ctxt "Se apri una"
	line "Ghicocca, puoi"
	para "catturarci i"
	line "#mon!"

	para "Prima che si"
	line "inventassero le"
	para "# Ball, si"
	line "usavano le"
	cont "Ghicocche."
	done

AzaleaPokecenterNPC3:
	ctxt "La frana a est di"
	line "qui ha bloccato"
	cont "il Percorso 33."
	done

AzaleaPokecenter_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $4, 5, AZALEA_TOWN
	warp_def $7, $5, 5, AZALEA_TOWN
	warp_def $0, $7, 1, POKECENTER_BACKROOM

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_SUPER_NERD, 7, 7, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaPokecenterNPC1, -1
	person_event SPRITE_POKEFAN_F, 4, 0, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaPokecenterNPC2, -1
	person_event SPRITE_FISHING_GURU, 1, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaPokecenterNPC3, -1
