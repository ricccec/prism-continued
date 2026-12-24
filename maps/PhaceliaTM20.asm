PhaceliaTM20_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhaceliaTM20NPC:
	faceplayer
	opentext
	checkevent EVENT_GET_TM20
	sif true
		jumptext .already_gave_TM_text
	writetext .before_giving_TM_text
	givetm TM_ENDURE + RECEIVED_TM
	setevent EVENT_GET_TM20
	closetextend

.before_giving_TM_text
	ctxt "Andre è tosto,"
	line "vero?"

	para "Questa mossa"
	line "aiuterà i tuoi"
	para "#mon a reggere"
	line "i suoi colpi più"
	cont "duri."
	sdone

.already_gave_TM_text
	ctxt "MT20 è Resistenza!"

	para "Quando il tuo"
	line "#mon la usa,"
	para "non andrà KO con"
	line "la prossima mossa"
	cont "del nemico."
	done

PhaceliaTM20_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $7, $2, 8, PHACELIA_CITY
	warp_def $7, $3, 8, PHACELIA_CITY

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 1
	person_event SPRITE_COOLTRAINER_M, 4, 5, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PhaceliaTM20NPC, -1
