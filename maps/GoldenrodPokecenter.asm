GoldenrodPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

GoldenrodPokecenterNPC1:
	ctxt "Ho aiutato a"
	line "ricostruire"
	para "Fiordoropoli dopo"
	line "il grande"
	para "terremoto di"
	line "qualche anno fa."

	para "Non è finita:"
	line "dobbiamo ancora"
	para "ricostruire la"
	line "Radiotorre."
	done

GoldenrodPokecenterNPC2:
	ctxt "Se avevi una"
	line "radio prima del"
	para "terremoto, potevi"
	line "sentire la musica"
	para "trasmessa dalla"
	line "Radiotorre."
	done

GoldenrodPokecenterNPC3:
	ctxt "Le specie di"
	line "#mon nel mondo"
	para "continuano ad"
	line "aumentare:"
	para "c'è sempre un"
	line "nuovo #mon da"
	cont "scoprire."
	done

GoldenrodPokecenter_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $4, 3, GOLDENROD_CITY
	warp_def $7, $5, 3, GOLDENROD_CITY
	warp_def $0, $7, 1, POKECENTER_BACKROOM

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_BLACK_BELT, 3, 5, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodPokecenterNPC1, -1
	person_event SPRITE_COOLTRAINER_F, 6, 9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, GoldenrodPokecenterNPC2, -1
	person_event SPRITE_FISHER, 4, 0, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, GoldenrodPokecenterNPC3, -1
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
