PhloxTown_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 2

	dbw 5, .set_fly_flag
	dbw MAPCALLBACK_TILES, .open_lab_door

.set_fly_flag
	setflag ENGINE_FLYPOINT_PHLOX_TOWN
	return

.open_lab_door
	checkevent EVENT_PHLOX_LAB_UNLOCKED
	sif true
		changeblock 14, 4, $17
	return

PhloxTownBingoSign:
	ctxt "Sala Bingo"
	done

PhloxTownAcquaMinesSign:
	ctxt "Acqua Mines"
	done

PhloxTownLabSign:
	ctxt "Laboratori"
	next "Algernon"
	done

PhloxTownTownSign:
	ctxt "Il tranquillo"
	next "crinale montano"
	done

PhloxTownNPC1:
	ctxt "Da queste parti fa"
	line "sempre freddo."

	para "Anche in piena"
	line "estate."
	done

PhloxTownNPC2:
	ctxt "Stavamo benissimo"
	line "a vivere"
	cont "isolati."

	para "Perché tutti"
	line "vogliono collegare"
	cont "ogni cosa?"

	para "Niente può più"
	line "starsene per conto"
	cont "suo?"
	done

PhloxTownNPC3:
	ctxt "Quell'edificio sta"
	line "sul mio posto di"
	cont "pesca migliore!"

	para "Avevano il permes-"
	line "so, non posso"
	cont "lamentarmi<...>"
	done

PhloxTownNPC4:
	ctxt "Qui vicino c'è una"
	line "grotta sotterranea"
	cont "nascosta."

	para "A volte, di"
	line "giorno, è tutta"
	cont "allagata!"
	done

PhloxTownLabDoor:
	opentext
	checkevent EVENT_PHLOX_LAB_UNLOCKED
	sif true
		jumptext .already_unlocked_text
	checkitem LAB_CARD
	sif false
		jumptext .locked_text
	setevent EVENT_PHLOX_LAB_UNLOCKED
	playsound SFX_TRANSACTION
	writetext .unlocked_door_text
	closetext
	changeblock 14, 4, $17
	reloadmappart
	end

.unlocked_door_text
	ctxt "Hai aperto la"
	line "porta con la"
	cont "Carta Lab!"
	sdone

.locked_text
	ctxt "La porta è"
	line "chiusa a chiave."
	done

.already_unlocked_text
	ctxt "La porta è già"
	line "aperta."
	done

PhloxTownBoyfriend:
	ctxt "La mia ragazza"
	line "doveva incontrarmi"
	para "qui al laboratorio"
	line "poco fa."

	para "Mi ha chiamato:"
	line "era qui, ma<...>"

	para "Forse si è allon-"
	line "tanata un po'."
	done

PhloxTown_MapEventHeader:: db 0, 0

.Warps: db 7
	warp_def 17, 13, 1, PHLOX_POKECENTER
	warp_def 23, 29, 1, PHLOX_MART
	warp_def 5, 14, 1, PHLOX_LAB_1F
	warp_def 27, 7, 2, PHLOX_ENTRY
	warp_def 23, 21, 1, PHLOX_BINGO
	warp_def 15, 21, 1, PHLOX_MYLES
	warp_def 9, 27, 2, ACQUA_PHLOXENTRANCE

.CoordEvents: db 0

.BGEvents: db 5
	signpost 25, 19, SIGNPOST_LOAD, PhloxTownBingoSign
	signpost 9, 23, SIGNPOST_LOAD, PhloxTownAcquaMinesSign
	signpost 5, 11, SIGNPOST_LOAD, PhloxTownLabSign
	signpost 29, 13, SIGNPOST_LOAD, PhloxTownTownSign
	signpost 5, 14, SIGNPOST_READ, PhloxTownLabDoor

.ObjectEvents: db 5
	person_event SPRITE_COOLTRAINER_M, 13, 30, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxTownNPC1, -1
	person_event SPRITE_YOUNGSTER, 29, 19, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxTownNPC2, -1
	person_event SPRITE_FISHING_GURU, 6, 20, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxTownNPC3, -1
	person_event SPRITE_POKEFAN_F, 16, 5, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxTownNPC4, -1
	person_event SPRITE_COOLTRAINER_M, 10, 13, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhloxTownBoyfriend, -1
