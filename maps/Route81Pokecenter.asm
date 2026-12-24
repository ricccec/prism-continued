Route81Pokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route81PokecenterNPC1:
	ctxt "Ho appena messo il"
	line "GPS sul telefono."

	para "Siamo a"
	line "32.206359,"
	cont "134.341771."

	para "Forte, eh?"
	done

Route81PokecenterNPC2:
	ctxt "No, non sono più"
	line "un Rocket."

	para "La indosso solo"
	line "per pura"
	cont "nostalgia."

	para "Erano i migliori"
	line "anni della mia"
	cont "vita<...>"
	done

Route81Pokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 6, ROUTE_81
	warp_def $7, $5, 6, ROUTE_81
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 3
	person_event SPRITE_ROCKER, 6, 8, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, Route81PokecenterNPC1, -1
	person_event SPRITE_ROCKET, 4, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, Route81PokecenterNPC2, -1
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
