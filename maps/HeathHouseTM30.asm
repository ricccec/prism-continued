HeathHouseTM30_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HeathHouseTM30NPC:
	faceplayer
	opentext
	checkevent EVENT_GET_TM30
	sif true
		jumptext .already_gave_TM_text
	writetext .give_TM_text
	givetm TM_SHADOW_BALL + RECEIVED_TM
	setevent EVENT_GET_TM30
	closetextend

.give_TM_text
	ctxt "Nuoti proprio"
	line "bene per la tua"
	cont "età."

	para "Ho già usato"
	line "questo strumento"
	para "su tutti i miei"
	line "#mon spettro;"
	para "lascia che lo"
	line "passi a te!"
	sdone

.already_gave_TM_text
	ctxt "La MT30 è"
	line "Palla Ombra."

	para "È un potente"
	line "attacco spettro"
	para "che può anche"
	line "ridurre la Dif."
	cont "Spec. nemica!"
	done

HeathHouseTM30_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $3, 3, HEATH_VILLAGE
	warp_def $7, $4, 3, HEATH_VILLAGE

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_GRANNY, 3, 2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, HeathHouseTM30NPC, -1
