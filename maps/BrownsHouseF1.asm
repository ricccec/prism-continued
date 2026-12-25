BrownsHouseF1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

BrownsHouseF1Mom:
	faceplayer
	opentext
	checkevent EVENT_FOUGHT_BROWN
	sif false
		jumptext .not_fought_yet_text
	checkevent EVENT_GOT_TM90
	sif true
		jumptext .already_gave_TM_text
	writetext .give_TM_text
	setevent EVENT_GOT_TM90
	givetm TM_PRISM_SPRAY + RECEIVED_TM
	jumptext .after_TM_text

.not_fought_yet_text
	ctxt "Sono in pena per"
	line "mio figlio Brown."

	para "Se mai lo trovi,"
	line "fammi sapere che"
	cont "sta bene."
	done

.give_TM_text
	ctxt "Cosa?"

	para "Brown è nella"
	line "Zona Misteriosa?"

	para "Poteva almeno"
	line "chiamare, ma mi"
	para "consola sapere"
	line "che è al sicuro."

	para "Accetta questo"
	line "regalo, ti prego."
	sdone

.after_TM_text
	ctxt "Questa MT contiene"
	line "una mossa unica,"
	cont "SpruzzoPrism."

	para "Il suo tipo cambia"
	line "a caso ogni volta"
	cont "che la usi!"
	done

.already_gave_TM_text
	ctxt "Grazie ancora per"
	line "aver dato pace al"
	para "cuore di una"
	line "vedova."
	done

BrownsHouseF1_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $2, 1, SEASHORE_CITY
	warp_def $7, $3, 1, SEASHORE_CITY
	warp_def $0, $7, 1, BROWNS_HOUSE_F2

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_BROWNS_MOM, 3, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, BrownsHouseF1Mom, -1
