SpurgePokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SpurgePokecenterNPC1:
	ctxt "Oh, di nuovo tu!"

	para "Sono io, quello di"
	line "cui parlano tutti!"

	para "Sai, il tizio che"
	line "ha fatto saltare"
	para "le rocce nella"
	line "grotta!"

	para "Credo che quella"
	line "esplosione abbia"
	para "spostato diverse"
	line "parti della"
	cont "grotta<...>"
	done

SpurgePokecenterNPC2:
	ctxt "Ho troppa paura"
	line "per uscire."

	para "Chissà cosa"
	line "succede là fuori<...>"
	done

SpurgePokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 1, SPURGE_CITY
	warp_def $7, $5, 1, SPURGE_CITY
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 3
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_R_HIKER, 6, 8, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgePokecenterNPC1, -1
	person_event SPRITE_TEACHER, 4, 6, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgePokecenterNPC2, -1
