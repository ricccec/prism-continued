LaurelPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

LaurelPokecenterNPC1:
	ctxt "I Magikarp sono"
	line "così patetici!"

	para "Perché mai"
	line "venerarli!?"
	done

LaurelPokecenterNPC2:
	ctxt "Perché quell'uomo"
	line "odia che la città"
	cont "cresca?"

	para "A me l'idea"
	line "entusiasma!"
	done

LaurelPokecenterNPC3:
	ctxt "Questa città sta"
	line "diventando a poco"
	para "a poco l'ennesimo"
	line "centro urbano"
	cont "qualunque."

	para "Mi fa star male."
	done

LaurelPokecenter_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $4, 6, LAUREL_CITY
	warp_def $7, $5, 6, LAUREL_CITY
	warp_def $0, $7, 1, POKECENTER_BACKROOM

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_POKEFAN_M, 3, 0, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, LaurelPokecenterNPC1, -1
	person_event SPRITE_COOLTRAINER_F, 6, 2, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, LaurelPokecenterNPC2, -1
	person_event SPRITE_GYM_GUY, 7, 9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, LaurelPokecenterNPC3, -1
