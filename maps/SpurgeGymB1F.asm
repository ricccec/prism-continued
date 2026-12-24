SpurgeGymB1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SpurgeGymB1FBoulder:
	ctxt "Ci sarà un modo"
	line "per spostarlo"
	para "senza usare un"
	line "#mon."
	done

SpurgeGymB1FExplodingRock:
	takeitem DYNAMITE
	sif false
		jumptext SpurgeGymB1FBoulder
	showtext .placed_dynamite_text
	applymovement PLAYER, .stand_back
	disappear 8
	playwaitsfx SFX_EGG_BOMB
	setevent EVENT_SPURGE_GYM_SMASHROCK
	end

.stand_back
	run_step_right
	run_step_right
	run_step_right
	run_step_down
	run_step_down
	run_step_down
	run_step_right
	run_step_right
	run_step_right
	step_end

.placed_dynamite_text
	ctxt "Dinamite piazzata"
	line "sulla roccia e"
	cont "miccia accesa!"

	para "Stai lontano!"
	sdone

SpurgeGymB1FThirdMon:
	setevent EVENT_SPURGE_GYM_POKEMON_3
	jump SpurgeGymGetPokemon

SpurgeGymB1FSixthMon:
	setevent EVENT_SPURGE_GYM_POKEMON_6
	jump SpurgeGymGetPokemon

SpurgeGymB1FButton:
	checkevent EVENT_SPURGE_GYM_PUSHROCK
	sif true
		jumptext .already_pressed_text
	opentext
	writetext .pressed_text
	playwaitsfx SFX_EGG_BOMB
	waitbutton
	disappear 3
	setevent EVENT_SPURGE_GYM_PUSHROCK
	closetextend

.pressed_text
	ctxt "Pulsante premuto!"
	done

.already_pressed_text
	ctxt "Il pulsante è già"
	line "stato premuto."
	done

SpurgeGymB1F_TrainerDisappears:
	teleport_from
	remove_person
	step_end

SpurgeGymB1FCadence:
	faceplayer
	checkcode VAR_PARTYCOUNT
	sif false
		jumptext .no_mons_text
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer CADENCE, 2
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	setevent EVENT_SPURGE_GYM_B1F_CADENCE
	playsound SFX_WARP_FROM
	applymovement 4, SpurgeGymB1F_TrainerDisappears
	disappear 4
	end

.no_mons_text
	ctxt "Un attimo!"

	para "Non puoi lottare"
	line "con me senza"
	para "nemmeno un #mon"
	line "con te!"
	done

.before_battle_text
	ctxt "TU!"

	para "Ogni volta che un"
	line "Capopalestra"
	para "perde, un po' di"
	line "rispetto se ne va"
	cont "nello scarico."

	para "Stavolta mi"
	line "rifaccio, con"
	para "TUTTO QUELLO CHE"
	line "HO!"
	sdone

.battle_won_text
	ctxt "Noo! Non di"
	line "nuovo!"
	done

.after_battle_text
	ctxt "Ancora una volta"
	line "hai demolito il"
	para "prestigio della"
	line "mia Palestra."
	sdone

SpurgeGymB1FJosiah:
	faceplayer
	opentext
	checkcode VAR_PARTYCOUNT
	sif false
		jumptext .no_mons_text
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer JOSIAH, 2
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	setevent EVENT_SPURGE_GYM_B1F_JOSIAH
	playsound SFX_WARP_FROM
	applymovement 5, SpurgeGymB1F_TrainerDisappears
	disappear 5
	end

.no_mons_text
	ctxt "Ehi, un attimo!"
	line "Non puoi lottare"
	para "con me se non hai"
	line "un #mon con"
	cont "te!"
	done

.before_battle_text
	ctxt "Come butta, socio"
	line "mio?"

	para "Mi avrai pure"
	line "arrostito quando"
	para "eri alle prime"
	line "armi, ma per me"
	para "era solo fortuna"
	line "del principiante."

	para "Stavolta faccio"
	line "fuoco e fiamme"
	cont "sul serio, vedrai!"
	sdone

.battle_won_text
	ctxt "Tu sì che spari"
	line "fuoco vero,"
	cont "amico!"
	done

.after_battle_text
	ctxt "Ah, scottato di"
	line "nuovo<...>"
	sdone

SpurgeGymB1FEdison:
	faceplayer
	checkcode VAR_PARTYCOUNT
	sif false
		jumptext SpurgeGymB1F_Text_GenericNeedOneMon
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer EDISON, 2
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	setevent EVENT_SPURGE_GYM_B1F_EDISON
	playsound SFX_WARP_FROM
	applymovement 6, SpurgeGymB1F_TrainerDisappears
	disappear 6
	end

.before_battle_text
	ctxt "Una lotta è una"
	line "lotta, e una"
	para "sconfitta è una"
	line "sconfitta."

	para "Ho studiato,"
	line "calcolato e"
	para "pianificato nuove"
	line "strategie contro"
	para "il tuo stile di"
	line "lotta così unico."

	para "Non sarò battuto"
	line "di nuovo!"
	sdone

.battle_won_text
	ctxt "Ma--come?!"
	done

.after_battle_text
	ctxt "Come ho potuto"
	line "essere così"
	cont "sciocco!"

	para "Ci sarà stata una"
	line "falla<...> ma dove?"
	sdone

SpurgeGymB1FRinji:
	faceplayer
	checkcode VAR_PARTYCOUNT
	sif false
		jumptext SpurgeGymB1F_Text_GenericNeedOneMon
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer RINJI, 2
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	setevent EVENT_SPURGE_GYM_B1F_RINJI
	playsound SFX_WARP_FROM
	applymovement 7, SpurgeGymB1F_TrainerDisappears
	disappear 7
	end

.before_battle_text
	ctxt "Salve."

	para "È passato un po'."

	para "Da come il mondo"
	line "vibra intorno a"
	para "te, sento che tu"
	line "e i tuoi #mon"
	para "siete molto più"
	line "forti, grazie al"
	para "vostro legame"
	line "unico."

	para "Mettiamolo alla"
	line "prova a dovere."
	sdone

.battle_won_text
	ctxt "Vedere crescere"
	line "il legame tra"
	para "#mon e"
	line "Allenatore è"
	para "un'esperienza che"
	line "insegna umiltà!"
	done

.after_battle_text
	ctxt "Buon viaggio,"
	line "amico mio!"
	sdone

SpurgeGymB1F_Text_GenericNeedOneMon:
	ctxt "Mi spiace, ma ti"
	line "serve almeno un"
	para "#mon per"
	line "lottare con me!"
	done

SpurgeGymB1F_MapEventHeader:: db 0, 0

.Warps: db 5
	warp_def 37, 25, 1, SPURGE_GYM_HOUSE
	warp_def 29, 9, 1, SPURGE_GYM_B2F_SIDESCROLL
	warp_def 17, 31, 2, SPURGE_GYM_B2F
	warp_def 7, 37, 3, SPURGE_GYM_B2F
	warp_def 5, 7, 4, SPURGE_GYM_B2F

.CoordEvents: db 0

.BGEvents: db 1
	signpost 27, 37, SIGNPOST_READ, SpurgeGymB1FButton

.ObjectEvents: db 9
	person_event SPRITE_POKE_BALL, 10, 2, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FThirdMon, EVENT_SPURGE_GYM_POKEMON_3
	person_event SPRITE_BOULDER, 29, 19, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXT, 0, SpurgeGymB1FBoulder, EVENT_SPURGE_GYM_PUSHROCK
	person_event SPRITE_CADENCE, 8, 20, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FCadence, EVENT_SPURGE_GYM_B1F_CADENCE
	person_event SPRITE_JOSIAH, 27, 32, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FJosiah, EVENT_SPURGE_GYM_B1F_JOSIAH
	person_event SPRITE_EDISON, 6, 7, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FEdison, EVENT_SPURGE_GYM_B1F_EDISON
	person_event SPRITE_BUGSY, 8, 37, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FRinji, EVENT_SPURGE_GYM_B1F_RINJI
	person_event SPRITE_ROCK, 33, 15, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FExplodingRock, EVENT_SPURGE_GYM_SMASHROCK
	person_event SPRITE_POKE_BALL, 26, 19, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, DYNAMITE, EVENT_SPURGE_GYM_B1F_DYNAMITE
	person_event SPRITE_POKE_BALL, 8, 16, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SpurgeGymB1FSixthMon, EVENT_SPURGE_GYM_POKEMON_6
