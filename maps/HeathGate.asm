HeathGate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HeathGateGuard:
	ctxt "Abbiamo aggiunto"
	line "altre porte sui"
	para "percorsi per più"
	line "sicurezza."

	para "Certi tipi strani"
	line "vanno in giro a"
	para "vandalizzare"
	line "tutto."
	done

HeathGateTrigger:
	checkevent EVENT_GOT_HM01
	sif true
		end
	setevent EVENT_GOT_HM01
	showtext .initial_text
	checkcode VAR_YCOORD
	sif =, 5, then
		applymovement PLAYER, .walk_up
	selse
		spriteface PLAYER, UP
	sendif
	opentext
	writetext .before_HM_text
	givetm HM_CUT + RECEIVED_TM
	jumptext .after_HM_text

.walk_up
	step_up
	step_end

.initial_text
	ctxt "Ehi, devo"
	line "parlarti."
	sdone

.before_HM_text
	ctxt "Non dire a"
	line "nessuno che ho"
	para "ignorato quella"
	line "lotta."

	para "Eh? Perché non ho"
	line "fermato il sig."
	para "Spandex con cui"
	line "hai lottato?"

	para "Mi ha urlato"
	line "contro quando ho"
	para "detto che vestiva"
	line "di spandex."

	para "Ci sono rimasto"
	line "male e ho deciso"
	para "di prendermi una"
	line "pausa."

	para "Se non fai la"
	line "spia, ti do"
	para "questa bella"
	line "MN."
	sdone

.after_HM_text
	ctxt "La MN01 è Taglio!"

	para "Potrai eliminare"
	line "i cespugli che ti"
	cont "bloccano la via."

	para "Come quello a est"
	line "di qui."

	para "Però ti servirà"
	line "la Medaglia Natura"

	para "per poterla"
	line "usare."
	done

HeathGate_PatrollerRed:
	trainer EVENT_HEATH_GATE_BEAT_RED_PATROLLER, PATROLLER, 15, .before_battle_text, .battle_won_text

	ctxt "Non mi piaci."

	para "Non piaci a"
	line "nessuno di noi."

	para "Dai<...> rimetti a"
	line "posto il mondo"
	para "e arrenditi."
	done

.before_battle_text
	ctxt "Oh, fantastico."
	line "Sei tu."

	para "So tutto quello"
	line "che hai fatto da"
	para "quella<...> seccante<...>"
	line "Pink Patroller."

	para "Non hai il"
	line "diritto di"
	para "intralciare così"
	line "il mio gruppo."

	para "Dovrò proprio"
	line "darti una bella"
	cont "lezione."
	done

.battle_won_text
	ctxt "Ma che ha la"
	line "gente!?"

	para "Io, un tempo tra"
	line "i più grandi"
	para "Allenatori al"
	line "mondo, battuto da"
	para "una mezzatacca"
	line "qualsiasi!"

	para "Non importa: ho"
	line "grandi piani per"
	para "rimettere a posto"
	line "Naljo."

	para "Stavolta ti è"
	line "andata bene, ma"
	para "tornerò. Puoi"
	line "contarci."
	done

HeathGate_MapEventHeader:: db 0, 0

.Warps
	db 4
	warp_def $4, $0, 7, HEATH_VILLAGE
	warp_def $5, $0, 8, HEATH_VILLAGE
	warp_def $4, $9, 1, ROUTE_74
	warp_def $5, $9, 2, ROUTE_74

.CoordEvents
	db 2
	xy_trigger 0, 4, 5, HeathGateTrigger
	xy_trigger 0, 5, 5, HeathGateTrigger

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_OFFICER, 2, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, HeathGateGuard, -1
	person_event SPRITE_PALETTE_PATROLLER, 3, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, HeathGate_PatrollerRed, EVENT_HEATH_GATE_BEAT_RED_PATROLLER
