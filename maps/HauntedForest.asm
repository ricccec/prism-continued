HauntedForest_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
 	db 1
	dbw MAPCALLBACK_NEWMAP, .reset_var

.reset_var
	seteventvar EVAR_TEMP, 0
	return

HauntedForest_Trainer_1:
	trainer EVENT_HAUNTED_FOREST_TRAINER_1, SAGE, 2, .before_battle_text, .battle_won_text

	ctxt "Una brocca si"
	line "riempie goccia a"
	cont "goccia."
	done

.before_battle_text
	ctxt "Un amico falso e"
	line "malvagio è più"
	para "temibile di una"
	line "bestia feroce."

	para "La bestia può"
	line "ferirti il corpo,"

	para "ma l'amico"
	line "malvagio ferirà"
	cont "la tua mente."
	done

.battle_won_text
	ctxt "L'ambizione è"
	line "come l'amore:"
	para "insofferente di"
	line "attese e rivali."
	done

HauntedForest_Trainer_2:
	trainer EVENT_HAUNTED_FOREST_TRAINER_2, SAGE, 1, .before_battle_text, .battle_won_text

	ctxt "L'odio non cessa"
	line "con l'odio, ma"
	cont "solo con l'amore."

	para "Questa è l'eterna"
	line "vera legge."
	done

.before_battle_text
	ctxt "Per chi vive con"
	line "saggezza, nemmeno"
	para "la morte è da"
	line "temere."
	done

.battle_won_text
	ctxt "È capace chi"
	line "crede di essere"
	cont "capace."
	done

HauntedForest_Trainer_3:
	trainer EVENT_HAUNTED_FOREST_TRAINER_3, MEDIUM, 1, .before_battle_text, .battle_won_text

	ctxt "Meglio di mille"
	line "parole vuote è"
	para "una sola parola"
	line "che porta pace."
	done

.before_battle_text
	ctxt "Non credere a"
	line "nulla, ovunque tu"
	para "lo legga e"
	line "chiunque l'abbia"
	para "detto, anche se"
	line "l'ho detto io -"
	para "a meno che non"
	line "concordi con la"
	para "tua ragione e il"
	line "tuo buon senso."
	done

.battle_won_text
	ctxt "Abbi compassione"
	line "di ogni essere,"
	para "ricco o povero."
	line "Ognuno ha le sue"
	cont "sofferenze."

	para "Alcuni soffrono"
	line "troppo, altri"
	cont "troppo poco."
	done

HauntedForestRedGravestone:
	writehalfword HauntedForestRedGravestoneText
	switch 0
HauntedForestGreyGravestone:
	writehalfword HauntedForestGreyGravestoneText
	switch 1
HauntedForestBlueGravestone:
	writehalfword HauntedForestBlueGravestoneText
	switch 2
HauntedForestYellowGravestone:
	writehalfword HauntedForestYellowGravestoneText
	switch 3
HauntedForestBrownGravestone:
	writehalfword HauntedForestBrownGravestoneText
	switch 4
HauntedForestTealGravestone:
	writehalfword HauntedForestTealGravestoneText
	writebyte 5
	sendif

	pushvar
	opentext
	writetext -1
	checkevent EVENT_HAUNTED_MANSION_KEY
	sif false, then
		writetext .touch_it_text
		yesorno
		sif true, then
			pullvar
			compareeventvar EVAR_TEMP
			sif true, then
				waitsfx
				playsound SFX_WRONG
				writetext .wrong_text
				waitsfx
				seteventvar EVAR_TEMP, 0
			selse
				pullvar
				addvar 1
				writeeventvar EVAR_TEMP
				sif =, 6, then
					writetext .got_key_text
					verbosegiveitem MANSION_KEY, 1
					waitbutton
					setevent EVENT_HAUNTED_MANSION_KEY
				selse
					waitsfx
					playsound SFX_GLASS_TING
					writetext .right_text
					waitsfx
				sendif
			sendif
		sendif
	sendif
	popvar
	closetextend

.touch_it_text
	ctxt "La tocchi?"
	done

.right_text
	ctxt "Che suono"
	line "rassicurante!"
	sdone

.wrong_text
	ctxt "Questo suono non"
	line "convince."
	sdone

.got_key_text
	ctxt "Una mano spunta"
	line "dal terreno e ti"
	cont "porge una chiave!"
	sdone

HauntedForestRedGravestoneText:
	ctxt "È una lapide"
	line "rossa."
	sdone

HauntedForestGreyGravestoneText:
	ctxt "È una lapide"
	line "grigia."
	sdone

HauntedForestBlueGravestoneText:
	ctxt "È una lapide"
	line "blu."
	sdone

HauntedForestYellowGravestoneText:
	ctxt "È una lapide"
	line "gialla."
	sdone

HauntedForestBrownGravestoneText:
	ctxt "È una lapide"
	line "marrone."
	sdone

HauntedForestTealGravestoneText:
	ctxt "È una lapide"
	line "verde acqua."
	sdone

HauntedForest_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $26, $d, 1, HAUNTED_FOREST_GATE
	warp_def $27, $d, 2, HAUNTED_FOREST_GATE
	warp_def $5, $6, 1, HAUNTED_MANSION

.CoordEvents
	db 0

.BGEvents
	db 6
	signpost $14, $06, SIGNPOST_READ, HauntedForestRedGravestone
	signpost $02, $21, SIGNPOST_READ, HauntedForestTealGravestone
	signpost $06, $26, SIGNPOST_READ, HauntedForestGreyGravestone
	signpost $06, $09, SIGNPOST_READ, HauntedForestYellowGravestone
	signpost $16, $23, SIGNPOST_READ, HauntedForestBrownGravestone
	signpost $18, $25, SIGNPOST_READ, HauntedForestBlueGravestone

.ObjectEvents
	db 5
	person_event SPRITE_POKE_BALL, 38, 29, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_NIGHT_SHADE, 0, EVENT_GOT_TM05
	person_event SPRITE_POKE_BALL, 19, 1, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, STARDUST, EVENT_HAUNTED_FOREST_ITEM_STARDUST
	person_event SPRITE_SAGE, 11, 14, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, HauntedForest_Trainer_1, -1
	person_event SPRITE_SAGE, 29, 15, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, HauntedForest_Trainer_2, -1
	person_event SPRITE_GRANNY, 10, 36, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, HauntedForest_Trainer_3, -1
