SpurgeMart_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SpurgeMartATM:
	opentext
	special Special_SpurgeMartBank
	endtext

SpurgeMartNPC1:
	ctxt "Dai un'occhiata,"
	line "qui ho giochi in"
	cont "abbondanza."

	para "Se ne vedi uno"
	line "che ti piace,"
	cont "dimmelo!"
	done

SpurgeMartNPC2:
	ctxt "La Gassosa non è"
	line "molto sana, ma"
	para "costa meno"
	line "dell'acqua."
	done

SpurgeMartNPC3:
	ctxt "Un tipo losco"
	line "tutto vestito di"
	para "rosso è venuto a"
	line "comprare da"
	cont "mangiare."

	para "E quando dico"
	line "rosso, DICO ROSSO!"

	para "Casco, tuta."
	line "Tutto rosso."

	para "Non ha voluto"
	line "togliersi il"
	para "casco, così ha"
	line "preso il cibo da"
	cont "asporto."
	done

SpurgeMartNPC4:
	ctxt "L'area ristoro"
	line "non manca mai di"
	para "riempirmi ben"
	line "bene il pancione."
	done

SpurgeMartNPC5:
	ctxt "Anche il mio"
	line "Snorlax adora"
	cont "questi hamburger."

	para "Lui può mangiarne"
	line "molti più di me."
	done

SpurgeMartNPC6:
	ctxt "Pare che il latte"
	line "venduto qui venga"
	para "da una piccola"
	line "fattoria di"
	cont "Johto."
	done

SpurgeMartNPC7:
	ctxt "Sto cercando di"
	line "farmi rimborsare"
	para "un gioco comprato"
	line "per mio figlio."

	para "Ma chi è <``>Frigo<''>,"
	line "poi? Sul serio?"

	para "E #mon Quartz"
	line "era pieno di"
	cont "parolacce!"

	para "Ed era pure per"
	line "tutte le età!"
	done

SpurgeMartNPC8:
	ctxt "Non so decidere"
	line "cosa comprare!"
	done

SpurgeMart_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $23, $14, 8, SPURGE_CITY
	warp_def $23, $15, 8, SPURGE_CITY

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 9, 10, SIGNPOST_RIGHT, SpurgeMartATM
	signpost 9, 11, SIGNPOST_LEFT, SpurgeMartATM

.ObjectEvents
	db 14
	person_event SPRITE_CLERK, 8, 2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_MART, 0, MART_STANDARD, SPURGE_STANDARD_MART_1, -1
	person_event SPRITE_CLERK, 19, 3, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_MART, 0, MART_STANDARD, SPURGE_STANDARD_MART_2, -1
	person_event SPRITE_CLERK, 10, 35, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_MART, 0, MART_STANDARD, SPURGE_STANDARD_MART_3, -1
	person_event SPRITE_CLERK, 12, 36, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_MART, 0, MART_STANDARD, SPURGE_STANDARD_MART_3, -1
	person_event SPRITE_CLERK, 30, 38, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_MART, 0, MART_STANDARD, SPURGE_STANDARD_MART_4, -1
	person_event SPRITE_CLERK, 24, 19, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_MART, 0, MART_GOLDTOKEN, SPURGE_GOLD_TOKEN_MART, -1
	person_event SPRITE_CLERK, 28, 1, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC1, -1
	person_event SPRITE_GENTLEMAN, 10, 17, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC2, -1
	person_event SPRITE_R_GAMBLER, 15, 24, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC3, -1
	person_event SPRITE_FISHER, 11, 33, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC4, -1
	person_event SPRITE_FISHER, 18, 28, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC5, -1
	person_event SPRITE_R_JRTRAINERM, 18, 5, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC6, -1
	person_event SPRITE_TEACHER, 26, 4, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC7, -1
	person_event SPRITE_YOUNGSTER, 29, 19, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, SpurgeMartNPC8, -1
