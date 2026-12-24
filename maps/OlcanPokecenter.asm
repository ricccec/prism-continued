OlcanPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw MAPCALLBACK_NEWMAP, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_OLCAN_ISLE
	return

OlcanPokecenterNPC1:
	ctxt "Di recente una"
	line "piccola scossa ha"
	cont "colpito l'isola."

	para "Il molo è"
	line "danneggiato: per"
	para "ora siamo"
	line "bloccati qui."
	done

OlcanPokecenterNPC2:
	ctxt "Potrei arrivare a"
	line "Southerly a nuoto,"
	para "ma il mare aperto"
	line "è infestato di"
	para "mostri marini!"

	para "Almeno questo"
	line "Centro è"
	cont "accogliente."
	done

OlcanPokecenterNPC3:
	ctxt "Gli abitanti di"
	line "Rankor sono una"
	para "comunità gentile"
	line "e ospitale."

	para "Spero che possano"
	line "mantenere la loro"
	cont "sovranità."
	done

OlcanPokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 2, OLCAN_ISLE
	warp_def $7, $5, 2, OLCAN_ISLE
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_LASS, 4, 7, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OlcanPokecenterNPC1, -1
	person_event SPRITE_BEAUTY, 4, 8, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, OlcanPokecenterNPC2, -1
	person_event SPRITE_GENTLEMAN, 6, 2, SPRITEMOVEDATA_WANDER, 0, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, OlcanPokecenterNPC3, -1
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
