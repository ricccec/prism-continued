SaxifragePokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaxifragePokecenterNPC1:
	ctxt "Ai #mon"
	line "reclusi non è"
	para "permesso usare il"
	line "Centro #mon<...>"

	para "Credo che certi"
	line "#mon non ci"
	cont "arrivino proprio."

	para "Molti sono stati"
	line "cresciuti male e"
	para "maltrattati dai"
	line "loro Allenatori."
	done

SaxifragePokecenterNPC2:
	ctxt "Questa isola è"
	line "molto trasandata."

	para "I #mon"
	line "selvatici girano"
	para "ancora liberi e"
	line "disturbano chi"
	cont "viene in visita."
	done

SaxifragePokecenterNPC3:
	ctxt "Trovo che le"
	line "condizioni dei"
	para "detenuti siano"
	line "molto crudeli."

	para "Umani e #mon"
	line "possono passare"
	para "giorni senza"
	line "ricevere un"
	cont "pasto."
	done

SaxifragePokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 3, SAXIFRAGE_ISLAND
	warp_def $7, $5, 3, SAXIFRAGE_ISLAND
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_BLACK_BELT, 7, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, SaxifragePokecenterNPC1, -1
	person_event SPRITE_TEACHER, 6, 1, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, SaxifragePokecenterNPC2, -1
	person_event SPRITE_YOUNGSTER, 4, 5, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, SaxifragePokecenterNPC3, -1
