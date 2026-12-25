PrisonWorkout_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PrisonWorkoutTrashCan:
	ctxt "C'è solo"
	line "spazzatura qui."
	done

PrisonWorkoutNPC1:
	ctxt "Ho sentito che"
	line "quest'isola era il"
	para "luogo di riposo"
	line "dei leggendari"
	para "Guardiani di"
	line "Naljo."

	para "Umani e altri"
	line "#mon non"
	para "potevano visitare"
	line "l'isola."

	para "Ma alla squadra di"
	line "operai non"
	cont "importava:"
	para "avevano l'ordine"
	line "di costruire una"
	para "prigione, e"
	line "l'hanno costruita"
	para "su questo luogo"
	line "storico."
	done

PrisonWorkoutNPC2:
	ctxt "L'allenamento è"
	line "l'unica gioia che"
	cont "mi resta<...>"

	para "Però non riempie"
	line "il vuoto."

	para "Quando mi hanno"
	line "arrestato, mi"
	para "hanno separato dai"
	line "miei #mon<...>"

	para "L'amicizia che"
	line "avevo con loro è"
	para "molto più forte di"
	line "quanto il mio"
	para "corpo potrà mai"
	line "diventare."
	done

PrisonWorkoutKeyGuy:
	faceplayer
	opentext
	checkevent EVENT_PRISON_WORKOUT_KEY
	sif true
		jumptext .key_given_text
	writetext .give_key_text
	verbosegiveitem CAGE_KEY, 1
	waitbutton
	sif false
		jumptext .no_space_text
	setevent EVENT_PRISON_WORKOUT_KEY
	closetextend

.give_key_text
	ctxt "Hah!"

	para "Che cosa vuoi,"
	line "mezza cartuccia?"

	para "Cerchi le chiavi?"

	para "Beh sì, ne ho"
	line "una di scorta."

	para "Non mi serve:"
	line "sono abbastanza"
	para "tosto per la vita"
	line "di prigione."
	sdone

.key_given_text
	ctxt "Devi continuare"
	line "a irrobustirti."

	para "Serve vera tempra"
	line "per sopravvivere"
	cont "qua dentro."
	done

.no_space_text
	ctxt "Prima però fai"
	line "spazio nella"
	cont "Borsa."
	done

PrisonWorkoutGuard:
	faceplayer
	opentext
	checkevent EVENT_PRISON_WORKOUT_TRAINER
	sif false, then
		writetext .before_battle_text
		winlosstext .battle_won_text, 0
		setlasttalked 255
		writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
		loadtrainer OFFICER, 7
		startbattle
		reloadmapafterbattle
		playmapmusic
		setevent EVENT_PRISON_WORKOUT_TRAINER
		jumptext .after_winning_text
	sendif
	checkevent EVENT_PRISON_ROOF_TRAINER_2
	sif false
		jumptext .already_beaten_text
	setevent EVENT_PRISON_B1F_KNOW_PASSWORD
	jumptext .password_text

.already_beaten_text
	ctxt "Ehi, tu."

	para "Dovresti partire"
	line "dai pesi più"
	cont "leggeri."

	para "Ci vorrà taaanto"
	line "tempo prima che"
	para "ti avvicini agli"
	line "altri qui dentro."
	done

.before_battle_text
	ctxt "Oh cavolo!"

	para "Mi hai fatto"
	line "prendere un colpo!"

	para "C'è stata molta"
	line "attività"
	para "paranormale da"
	line "queste parti."

	para "So io cosa mi"
	line "calmerà."

	para "Una lotta #mon!"
	sdone

.battle_won_text
	ctxt "È ridicolo."
	done

.after_winning_text
	ctxt "Fai attenzione"
	line "di sotto."

	para "Quei #mon sono"
	line "imprevedibili."
	done

.password_text
	ctxt "Come dici?"

	para "Johnny ha detto"
	line "che posso darti"
	cont "la password?"

	para "Ah, OK."
	line "Scusa allora."

	para "La password del"
	line "cancello è:"
	cont "Wigglyjelly."

	para "Unisce i miei"
	line "dolci preferiti e"
	para "il #mon"
	line "d'infanzia di"
	cont "Grady!"

	para "O forse era:"
	line "Jigglydoughnut<...>?"

	para "No, no, no! Sono"
	line "certo che è"
	cont "Wigglyjelly!"
	done

PrisonWorkoutNurse:
	faceplayer
	opentext
	writetext .before_healing_text
	special HealParty
	special Special_BattleTowerFade
	playwaitsfx SFX_HEAL_POKEMON
	special FadeInPalettes
	jumptext .after_healing_text

.before_healing_text
	ctxt "Hai l'aria stanca."

	para "Su, riposati qui."
	sdone

.after_healing_text
	ctxt "Ecco fatto, hai un"
	line "aspetto migliore."

	para "Torna quando vuoi"
	line "riposare."
	done

PrisonWorkout_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $8, $0, 10, PRISON_F1
	warp_def $9, $0, 11, PRISON_F1

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 15, 18, SIGNPOST_TEXT, PrisonWorkoutTrashCan
	signpost 3, 18, SIGNPOST_TEXT, PrisonWorkoutTrashCan

	;people-events
	db 5
	person_event SPRITE_BLACK_BELT, 14, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, PrisonWorkoutNPC1, -1
	person_event SPRITE_BLACK_BELT, 4, 14, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, PrisonWorkoutNPC2, -1
	person_event SPRITE_BLACK_BELT, 10, 9, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PrisonWorkoutKeyGuy, -1
	person_event SPRITE_OFFICER, 13, 17, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, PrisonWorkoutGuard, -1
	person_event SPRITE_NURSE, 2, 16, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, PrisonWorkoutNurse, -1
