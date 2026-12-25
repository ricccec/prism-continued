MoragaPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MoragaPokecenterNPC1:
	ctxt "Hanno rinnovato"
	line "la Centrale qui"
	cont "vicino."

	para "E hanno lasciato"
	line "lì i #mon che"
	cont "ci vivevano!"

	para "Io ci ho preso un"
	line "Electabuzz!"
	done

MoragaPokecenterNPC2:
	ctxt "Collezioni le"
	line "Medaglie di Rijon?"

	para "Beh, ti aspetta"
	line "una strada in"
	cont "salita."
	done

MoragaPokecenterNPC3:
	ctxt "Se mai aprirò una"
	line "Palestra, sarà per"
	cont "soli uomini."

	para "Lascerà tutti a"
	line "bocca aperta."
	done

MoragaPokecenter_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $4, 6, MORAGA_TOWN
	warp_def $7, $5, 6, MORAGA_TOWN
	warp_def $0, $7, 1, POKECENTER_BACKROOM

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_SUPER_NERD, 3, 8, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MoragaPokecenterNPC1, -1
	person_event SPRITE_FISHING_GURU, 5, 6, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MoragaPokecenterNPC2, -1
	person_event SPRITE_GENTLEMAN, 4, 1, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MoragaPokecenterNPC3, -1
