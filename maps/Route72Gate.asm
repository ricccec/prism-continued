Route72Gate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route72GateNPC1:
	ctxt "Più avanti c'è il"
	line "Percorso 72."

	para "È pieno di"
	line "Allenatori ansiosi"
	cont "di lottare."

	para "Francamente<...>"

	para "Che sfigati."
	done

Route72GateNPC2:
	ctxt "Devo riflettere"
	line "un po'<...>"

	para "Il mio #mon mi"
	line "odia e non so"
	cont "perché<...>"
	done

Route72GateNPC3:
	ctxt "Le scale portano"
	line "giù in una grotta:"
	cont "fai attenzione."
	done

Route72GateOldMan:
	faceplayer
	checkevent EVENT_BIG_SHINY_BALL_REWARD
	sif true
		jumptext .after_giving_shiny_balls_text
	checkevent EVENT_ROUTE_72_GATE_POKEBALLS
	sif false, then
		opentext
		writetext .before_giving_pokeballs_text
		setevent EVENT_ROUTE_72_GATE_POKEBALLS
		verbosegiveitem POKE_BALL, 5
		waitbutton
	sendif
	checkcode VAR_DEXCAUGHT
	sif <, 253
		jumptext .after_giving_pokeballs_text
	opentext
	writetext .show_all_pokemon_text
	verbosegiveitem SHINY_BALL, 20
	waitbutton
	setevent EVENT_BIG_SHINY_BALL_REWARD
	jumptext .gave_shiny_balls_text

.gave_shiny_balls_text
	ctxt "Queste Ball rare"
	line "rendono cromatico"
	cont "ogni #mon!"

	para "Hanno uno strano"
	line "effetto su alcune"
	cont "specie."

	para "Ma io non l'ho mai"
	line "visto coi miei"
	cont "occhi."

	para "Usale con"
	line "saggezza!"
	done

.before_giving_pokeballs_text
	ctxt "Salve."

	para "Ti piacerebbe"
	line "completare il"
	cont "#dex un giorno?"

	para "Se sì, forse"
	line "posso darti una"
	cont "mano!"

	para "Non è granché, ma"
	line "un piccolo aiuto"
	cont "lo darà."
	prompt

.after_giving_pokeballs_text
	ctxt "Sogno di vedere un"
	line "#dex di Naljo"
	cont "completo."

	para "Torna quando ce"
	line "l'hai fatta!"
	done

.show_all_pokemon_text
	ctxt "Ma cosa vedo?!"

	para "253 #mon!"

	para "Straordinario!"

	para "Un'impresa simile"
	line "va assolutamente"
	cont "premiata!"

	para "Oh, ci sono!"

	para "Abbine cura, mi"
	line "raccomando."
	sdone

.after_giving_shiny_balls_text
	ctxt "La tua impresa è"
	line "motivo di grande"
	cont "orgoglio."

	para "Completare il"
	line "#dex di Naljo"
	cont "non è da tutti!"
	done

Route72Gate_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 9
	warp_def $0, $4, 1, ROUTE_72
	warp_def $0, $5, 2, ROUTE_72
	warp_def $7, $4, 1, ROUTE_71_WEST
	warp_def $7, $5, 1, ROUTE_71_WEST
	warp_def $e, $4, 4, OXALIS_CITY
	warp_def $e, $5, 10, OXALIS_CITY
	warp_def $15, $4, 3, ROUTE_72
	warp_def $15, $5, 3, ROUTE_72
	warp_def $7, $8, 6, CLATHRITE_1F

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_OFFICER, 4, 9, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, Route72GateNPC1, -1
	person_event SPRITE_OFFICER, 17, 0, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, Route72GateNPC2, -1
	person_event SPRITE_GRAMPS, 3, 3, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, Route72GateNPC3, -1
	person_event SPRITE_POKEFAN_M, 6, 0, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, Route72GateOldMan, -1
