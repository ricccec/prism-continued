MilosB1F_MapScriptHeader:
 ;trigger count
	db 2
	maptrigger MilosB1FCutscene
	maptrigger GenericDummyScript
 ;callback count
	db 0

MilosB1FLemonadeDude:
	faceplayer
	opentext
	checkevent EVENT_MILOS_CATACOMBS_RAZOR_FANG
	sif true
		jumptext .already_got_razor_fang_text
	writetext .intro_text
	yesorno
	sif false
		jumptext .said_no_text
	checkitem LEMONADE
	sif false
		jumptext .no_lemonade_text
	verbosegiveitem RAZOR_FANG, 1
	waitbutton
	sif false
		jumptext .no_room_text
	takeitem LEMONADE, 1
	setevent EVENT_MILOS_CATACOMBS_RAZOR_FANG
	jumptext .gave_lemonade_text

.already_got_razor_fang_text
	ctxt "Quell'Affilodente"
	line "è davvero"
	cont "intrigante."

	para "L'ho trovato in un"
	line "piano più in"
	cont "basso."

	para "Pare appartenesse"
	line "a un'antica"
	cont "civiltà."
	done

.intro_text
	ctxt "Adoro il"
	line "Lemonsucco!"

	para "Se me ne porti un"
	line "bicchiere, ti darò"
	para "un bel reperto"
	line "antico!"

	para "Allora, che dici<...>"
	line "me lo dai?"
	done

.said_no_text
	ctxt "Beh, non è molto"
	line "gentile."
	done

.no_lemonade_text
	ctxt "Non puoi fregarmi:"
	line "non hai neanche"
	para "un bicchiere di"
	line "Lemonsucco!"
	done

.gave_lemonade_text
	ctxt "Magnifico, non"
	line "vedo l'ora di"
	cont "berlo!"

	para "Un momento<...>"

	para "Mai sentito"
	line "parlare di"
	cont "borsa frigo?"

	para "O almeno di un"
	line "thermos?"
	done

.no_room_text
	ctxt "Non hai spazio per"
	line "il reperto!"

	para "Non posso prendere"
	line "il Lemonsucco"
	para "senza darti niente"
	line "in cambio<...>"
	done

MilosB1F_YellowPatroller:
	trainer EVENT_MILOS_B1F_TRAINER_1, PATROLLER, 4, .before_battle_text, .battle_won_text

	ctxt "Senti, oggi è una"
	line "giornataccia."

	para "Non ho voglia di"
	line "parlarti."
	done

.before_battle_text
	ctxt "Sul serio?"
	done

.battle_won_text
	ctxt "Ehi, ma dai!"
	done

MilosB1FCutscene:
	opentext
	writetext .text_1
	writetext .text_2
	writetext .text_3
	writetext .text_4
	writetext .text_5
	spriteface 4, RIGHT
	writetext .text_6
	spriteface 6, LEFT
	writetext .text_7
	writetext .text_8
	writetext .text_9
	writetext .text_10
	spriteface 4, UP
	spriteface 6, UP
	writetext .text_11
	writetext .text_12
	writetext .text_13
	writetext .text_14
	writetext .text_15
	writetext .text_16
	writetext .text_17
	writetext .text_18
	writetext .text_19
	writetext .text_20
	writetext .text_21
	closetext
	follow 5, 8
	applymovement 5, .numbered_people_leaving
	opentext
	writetext .text_22
	writetext .text_23
	writetext .text_24
	spriteface 6, LEFT
	writetext .text_25
	closetext
	applymovement 6, .patrollers_leaving
	opentext
	writetext .text_26
	follow 4, 7
	closetext
	applymovement 4, .patrollers_leaving
	setevent EVENT_MILOS_CUTSCENE
	disappear 4
	disappear 5
	disappear 6
	disappear 7
	disappear 8
	dotrigger 1
	end

.numbered_people_leaving
	step_left
	step_left
	step_up
	step_left
	step_left
	step_left
	step_end

.patrollers_leaving
	step_up
	step_up
	step_left
	step_left
	step_left
	step_up
	step_left
	step_left
	step_end

.text_1
	ctxt "Black: Allora,"
	line "capo."

	para "Quando ci pagate"
	line "per questo lavoro?"
	sdone

.text_2
	ctxt "N. 13: Sarete"
	line "pagati quando"
	para "farete il vostro"
	line "lavoro!"
	sdone

.text_3
	ctxt "Yellow: Ma noi lo"
	line "stiamo facendo per"
	cont "bene!"
	sdone

.text_4
	ctxt "N. 08: Ah sì,"
	line "signorina? Allora"
	para "spiegami perché la"
	line "polizia sospetta"
	para "che ci sia del"
	line "losco nella città"
	cont "sotterranea?"
	sdone

.text_5
	ctxt "Black: Sarà per"
	line "tutti quegli"
	para "strani terremoti"
	line "così forti<...>"
	sdone

.text_6
	ctxt "Green:"
	line "<``>Signorina<''>?"

	para "Aspetta<...> Amico."

	para "Sei una ragazza?"
	sdone

.text_7
	ctxt "Yellow: Certo che"
	line "sì! Abbiamo fatto"
	para "il liceo insieme,"
	line "ricordi!?"
	sdone

.text_8
	ctxt "Green: <...>Non mi"
	line "risulta che il"
	para "nostro liceo"
	line "ammettesse le"
	cont "ragazze."
	sdone

.text_9
	ctxt "Yellow: Già, mi"
	line "hanno fatta"
	cont "entrare lo stesso."

	para "Qualche problema,"
	line "eh?"
	sdone

.text_10
	ctxt "N. 13: Sarebbe"
	line "questo <``>fare il"
	cont "vostro lavoro<''>?"
	sdone

.text_11
	ctxt "N. 08: Non posso"
	line "credere che il"
	para "capo abbia assunto"
	line "questi qui."
	sdone

.text_12
	ctxt "N. 13: Potete fare"
	line "SILENZIO e fare il"
	para "vostro maledetto"
	line "lavoro?"

	para "Niente polizia!"

	para "Chiaro?"
	sdone

.text_13
	ctxt "Yellow: Chiaro, ma"
	line "non è della"
	para "polizia che dovete"
	line "preoccuparvi<...>"
	sdone

.text_14
	ctxt "Green: C'è un"
	line "ragazzino di una"
	para "regione lontana"
	line "che continua a"
	cont "intralciarci!"
	sdone

.text_15
	ctxt "Black: Ovviamente,"
	line "qualunque cosa"
	para "facciamo, ci"
	line "ritroveremo quel,"
	para "ehm, <``>fastidio<''>"
	line "tra i piedi."
	sdone

.text_16
	ctxt "Yellow: Sarà il"
	line "nostro destino,"
	cont "immagino."
	sdone

.text_17
	ctxt "Green: Già."
	sdone

.text_18
	ctxt "N. 13: Beh, se è"
	line "così<...>"

	para "Riferirò al capo"
	line "di questo"
	cont "<``>prodigio<''>."
	sdone

.text_19
	ctxt "N. 08: Ma ce ne"
	line "occuperemo noi."
	sdone

.text_20
	ctxt "N. 13: Non"
	line "preoccupatevi."
	sdone

.text_21
	ctxt "N. 08: Comunque,"
	line "voi tre dite al"
	para "vostro capo di"
	line "continuare con"
	para "queste<...>"
	line "<``>distrazioni<''>."

	para "Siamo vicinissimi"
	line "a completare il"
	cont "progetto, ormai."
	sdone

.text_22
	ctxt "Green: Però che"
	line "bel siparietto"
	cont "abbiamo fatto."
	sdone

.text_23
	ctxt "Yellow: Sì, ma"
	line "come fai a non"
	para "sapere se sono"
	line "maschio o"
	cont "femmina<...>?"

	para "Credevo stessimo"
	line "insieme da anni!"
	sdone

.text_24
	ctxt "Green: Stiamo"
	line "COSA? <...>Perché"
	cont "pensi questo?"
	sdone

.text_25
	ctxt "Yellow: <...>"
	prompt

.text_26
	ctxt "Green: Aspetta, a"
	line "volte col casco"
	cont "non si sente bene."
	sdone

MilosB1F_MapEventHeader:: db 0, 0

.Warps
	db 6
	warp_def $21, $21, 8, MILOS_F1
	warp_def $3, $3, 1, MILOS_B2F
	warp_def $21, $7, 5, MILOS_F1
	warp_def $11, $3, 1, MILOS_B2FB
	warp_def $4, $8, 3, MILOS_B2F
	warp_def $5, $8, 3, MILOS_B2F

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 7
	person_event SPRITE_POKEFAN_M, 6, 36, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, MilosB1FLemonadeDude, -1
	person_event SPRITE_PALETTE_PATROLLER, 6, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_GENERICTRAINER, 2, MilosB1F_YellowPatroller, EVENT_MILOS_B1F_TRAINER_1
	person_event SPRITE_PALETTE_PATROLLER, 31, 33, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_MILOS_CUTSCENE
	person_event SPRITE_SCIENTIST, 29, 32, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_MILOS_CUTSCENE
	person_event SPRITE_PALETTE_PATROLLER, 31, 34, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_MILOS_CUTSCENE
	person_event SPRITE_PALETTE_PATROLLER, 31, 32, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_MILOS_CUTSCENE
	person_event SPRITE_SCIENTIST, 29, 34, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_MILOS_CUTSCENE
