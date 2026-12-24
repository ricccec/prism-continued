LaurelGate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

LaurelGateGuard:
	ctxt "Fare la guardia"
	line "paga benissimo."

	para "E cosa faccio?"

	para "Sto qui tutto il"
	line "giorno a far"
	cont "niente!"

	para "Viva il"
	line "capitalismo!"
	done

LaurelGateNPC1:
	ctxt "Stanno costruendo"
	line "queste porte sui"
	cont "percorsi ovunque<...>"
	done

LaurelGateNPC2:
	ctxt "Gli umani non"
	line "vivevano a Naljo"
	para "finché i"
	line "Protettori non vi"
	para "portarono i puri"
	line "di cuore."
	done

LaurelGate_MapEventHeader:: db 0, 0

.Warps
	db 4
	warp_def $4, $0, 1, ROUTE_75
	warp_def $5, $0, 2, ROUTE_75
	warp_def $4, $9, 12, LAUREL_CITY
	warp_def $5, $9, 1, LAUREL_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_OFFICER, 2, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, LaurelGateGuard, -1
	person_event SPRITE_ROCKER, 6, 8, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 1, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, LaurelGateNPC1, -1
	person_event SPRITE_TEACHER, 1, 0, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, LaurelGateNPC2, -1
