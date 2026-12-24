SoutherlyPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SoutherlyPokecenterNPC1:
	ctxt "Ernest un tempo"
	line "era un pompiere!"

	para "L'esperienza gli"
	line "ha insegnato a"
	para "proteggere i suoi"
	line "#mon di fuoco!"
	done

SoutherlyPokecenterNPC2:
	ctxt "Non so molto di"
	line "Naljo."

	para "Una volta c'era"
	line "un ponte al"
	para "Palmtree Resort,"
	line "ma una tempesta"
	para "lo distrusse anni"
	line "fa."

	para "Da allora nessuno"
	line "si mette d'accordo"
	para "su chi paga la"
	line "ricostruzione."
	done

SoutherlyPokecenterNPC3:
	ctxt "Hai surfato tutto"
	line "quel tragitto?"

	para "I tuoi #mon"
	line "saranno sfiniti!"

	para "Meno male che sei"
	line "nel posto giusto!"
	done

SoutherlyPokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 7, SOUTHERLY_CITY
	warp_def $7, $5, 7, SOUTHERLY_CITY
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_ROCKER, 5, 3, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyPokecenterNPC1, -1
	person_event SPRITE_SUPER_NERD, 7, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyPokecenterNPC2, -1
	person_event SPRITE_POKEFAN_M, 3, 1, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyPokecenterNPC3, -1
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
