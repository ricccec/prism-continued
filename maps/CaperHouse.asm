CaperHouse_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

CaperHouseNPC:
	ctxt "Oh, una faccia"
	line "nuova."

	para "Cosa ti porta a"
	line "Caper Ridge?"

	para "<...>"

	para "Come!?"

	para "Giù dal buco"
	line "della miniera?"

	para "Devo proprio"
	line "metterci una"
	cont "scala<...>"
	done

CaperHouse_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $2, 3, CAPER_RIDGE
	warp_def $7, $3, 3, CAPER_RIDGE

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_POKEFAN_M, 3, 2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, CaperHouseNPC, -1
