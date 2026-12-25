Apartments2D_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Apartments2DNPC:
	faceplayer
	opentext
	checkevent EVENT_SPURGE_APARTMENT_TM67
	sif true
		jumptext .after_giving_TM_text
	writetext .give_TM_text
	givetm TM_TRI_ATTACK + RECEIVED_TM
	setevent EVENT_SPURGE_APARTMENT_TM67
	closetextend

.give_TM_text
	ctxt "Il mondo è in"
	line "continuo"
	cont "cambiamento."

	para "La tecnologia"
	line "cresce e non"
	para "accenna a"
	line "fermarsi."

	para "Quindi devo"
	line "liberarmi di"
	para "questa MT, per"
	line "andare contro"
	cont "corrente."

	para "E poi devo fare"
	line "spazio nel mio"
	cont "appartamento<...>"
	sdone

.after_giving_TM_text
	ctxt "La MT67 è"
	line "Tripletta."

	para "Il suo tipo unisce"
	line "Fuoco, Ghiaccio"
	cont "ed Elettro."

	para "Può anche"
	line "scottare,"
	para "congelare o"
	line "paralizzare"
	cont "il nemico."
	done

Apartments2D_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $9, $4, 3, APARTMENTS_F3
	warp_def $9, $5, 3, APARTMENTS_F3

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_SCIENTIST, 5, 2, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, Apartments2DNPC, -1
