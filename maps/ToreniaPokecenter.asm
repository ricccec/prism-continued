ToreniaPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

ToreniaPokecenterNPC1:
	ctxt "Perché proprio la"
	line "città più nuova ha"
	cont "il Magnetotreno?"
	done

ToreniaPokecenterNPC2:
	ctxt "Non ho mai fortuna"
	line "coi giochi da"
	cont "tavolo."

	para "Come quello della"
	line "sala Pachisi."

	para "<``>Muoio<''> sempre."
	done

ToreniaPokecenterNPC3:
	ctxt "Questa città è"
	line "nuova di zecca."

	para "Per questo ha"
	line "tante stradine"
	cont "strette."
	done

ToreniaPokecenter_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 7, 4, 6, TORENIA_CITY
	warp_def 7, 5, 6, TORENIA_CITY
	warp_def 0, 7, 1, POKECENTER_BACKROOM

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_GENTLEMAN, 7, 0, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, ToreniaPokecenterNPC1, -1
	person_event SPRITE_ROCKER, 4, 7, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, ToreniaPokecenterNPC2, -1
	person_event SPRITE_R_ENGINEER, 4, 2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, ToreniaPokecenterNPC3, -1
