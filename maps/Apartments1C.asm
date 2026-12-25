Apartments1C_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Apartments1CNPC:
	ctxt "Come, ho scordato"
	line "di chiudere a"
	cont "chiave?"

	para "Mi spiace, ma"
	line "devo chiederti"
	cont "di uscire."

	para "Subito?"
	done

Apartments1C_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $2, 6, APARTMENTS_F2
	warp_def $7, $3, 6, APARTMENTS_F2

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_TEACHER, 4, 5, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, Apartments1CNPC, -1
