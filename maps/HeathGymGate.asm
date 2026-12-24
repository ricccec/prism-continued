HeathGymGate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HeathGymGateNPC:
	ctxt "Tempo fa questa"
	line "regione era"
	para "protetta dai"
	line "cosiddetti"
	cont "Guardiani."

	para "Solo i"
	line "discendenti del"
	para "Messaggero"
	line "potevano"
	cont "domarli."

	para "L'unico"
	line "discendente noto"
	para "è un Allenatore"
	line "molto forte."

	para "Si è trasferito"
	line "tanto tempo fa,"
	para "insieme alla sua"
	line "famiglia."
	done

HeathGymGate_MapEventHeader:: db 0, 0

.Warps
	db 4
	warp_def $9, $d, 1, HEATH_GYM
	warp_def $9, $e, 1, HEATH_GYM
	warp_def $6, $13, 2, HEATH_VILLAGE
	warp_def $7, $13, 1, HEATH_VILLAGE

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_KIMONO_GIRL, 5, 13, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HeathGymGateNPC, -1
