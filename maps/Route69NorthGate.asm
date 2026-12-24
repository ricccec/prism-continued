Route69NorthGate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route69NorthGateGuard:
	ctxt "Perché mai c'è una"
	line "porta quaggiù?"

	para "Mi pare del tutto"
	line "arbitrario."

	para "Cosa dovrei"
	line "sorvegliare, poi?"

	para "Siamo in mezzo al"
	line "nulla."

	para "I moli a nord"
	line "sono chiaramente"
	para "abbandonati, e il"
	line "percorso a sud è"
	para "messo proprio"
	line "male."

	para "Perché sono qui?"

	para "Perché c'è"
	line "qualcuno qui?"

	para "<...>"

	para "Mai più litigare"
	line "col mio"
	cont "superiore<...>"
	done

Route69NorthGate_MapEventHeader:: db 0, 0

.Warps: db 4
	warp_def 0, 4, 1, ROUTE_69_NORTH
	warp_def 0, 5, 2, ROUTE_69_NORTH
	warp_def 7, 4, 5, ROUTE_69_SOUTH
	warp_def 7, 5, 5, ROUTE_69_SOUTH

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 1
	person_event SPRITE_OFFICER,  3,  0, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, Route69NorthGateGuard, -1
