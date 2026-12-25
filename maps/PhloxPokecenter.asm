PhloxPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhloxPokecenterNPC1:
	ctxt "Resto qui dentro"
	line "finché fuori non"
	cont "si scalda un po'."
	done

PhloxPokecenterNPC2:
	ctxt "Però, questo paese"
	line "di montagna è"
	cont "inebriante."

	para "Quasi quasi compro"
	line "casa e mi"
	cont "trasferisco qui!"
	done

PhloxPokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 1, PHLOX_TOWN
	warp_def $7, $5, 1, PHLOX_TOWN
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 3
	person_event SPRITE_ROCKER, 4, 1, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, PhloxPokecenterNPC1, -1
	person_event SPRITE_GENTLEMAN, 6, 8, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, PhloxPokecenterNPC2, -1
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
