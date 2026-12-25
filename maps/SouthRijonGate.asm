SouthRijonGate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .unlock_rijon_second_half

.unlock_rijon_second_half
	setevent EVENT_RIJON_SECOND_PART
	return

SouthRijonGateDirectionsSign:
	text "<UP> Merson City"
	next "<DOWN> Confine"
	done

SouthRijonGateBorderSign:
	signpostheader 2
	ctxt "Confine chiuso per"
	next "colpa di un virus"
	next "contagioso."
	nl   ""
	next "Su la mascherina!"
	done

SouthRijonGate_NPC_1:
	text "Hanno chiuso il"
	line "confine!"

	para "Il cartello dice"
	line "che temono una"
	cont "malattia."

	para "Per me è solo"
	line "paranoia."
	done

SouthRijonGate_MapEventHeader:: db 0, 0

.Warps: db 0

.CoordEvents: db 0

.BGEvents: db 2
	signpost 21, 11, SIGNPOST_LOAD, SouthRijonGateDirectionsSign
	signpost 31,  9, SIGNPOST_LOAD, SouthRijonGateBorderSign

.ObjectEvents: db 1
	person_event SPRITE_COOLTRAINER_F, 23,  7, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SouthRijonGate_NPC_1, -1
