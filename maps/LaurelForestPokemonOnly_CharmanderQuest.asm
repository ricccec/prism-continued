LaurelForestPokemonOnlyCharmander:
	faceplayer
	cry CHARMANDER
	opentext
	loadvar wItemQuantityChangeBuffer, 1
	checkitem GIANT_ROCK
	sif false, then
		setevent EVENT_POKEONLY_TALKED_TO_CHARMANDER
		jumptext .explanation_text
	sendif
	checkevent EVENT_POKEONLY_TALKED_TO_CHARMANDER
	setevent EVENT_POKEONLY_TALKED_TO_CHARMANDER
	sif false
		writetext .explanation_text
	checkevent EVENT_POKEONLY_CHARMANDER_PUSHED_BOULDER_1
	iftrue .blockWater
	loadvar wItemQuantityChangeBuffer, 2
	checkitem GIANT_ROCK
	iftrue .placeBothRocks
	writetext .first_rock_text
	closetext
	scall .PlaceFirstRock
	jumptext .need_another_rock_text

.placeBothRocks
	writetext .both_rocks_text
	closetext
	scall .PlaceFirstRock
	jump .afterPlacingFirstRock

.blockWater
	writetext .second_rock_text
	closetext
.afterPlacingFirstRock
	changeblock 48, 26, $85
	playsound SFX_STRENGTH
	reloadmappart
	pause 64
	changeblock 46, 26, $5d
	playsound SFX_WHIRLWIND
	reloadmappart
	pause 16
	changeblock 44, 26, $5d
	reloadmappart
	pause 16
	changeblock 44, 28, $5d
	playsound SFX_WHIRLWIND
	reloadmappart
	pause 16
	changeblock 46, 28, $5d
	reloadmappart
	pause 16
	changeblock 46, 30, $5d
	playsound SFX_WHIRLWIND
	reloadmappart
	pause 16
	scall TriggerFillPond
	reloadmappart

	setevent EVENT_POKEONLY_CHARMANDER_PUSHED_BOULDER_2
	takeitem GIANT_ROCK, 1
	showtext .water_vanished_text
	writehalfword .cross_bridge
	checkcode VAR_FACING
	sif =, RIGHT
		writehalfword .cross_bridge_player_to_the_left
	applymovement 3, -1
	disappear 3
	end

.PlaceFirstRock
	changeblock $30, $1a, $cf
	playsound SFX_STRENGTH
	reloadmappart
	pause 64
	setevent EVENT_POKEONLY_CHARMANDER_PUSHED_BOULDER_1
	takeitem GIANT_ROCK, 1
	end

.cross_bridge
	step_left
	step_left
	step_left
	step_up
	step_up
	step_up
	step_right
	step_up
	step_up
	step_end

.cross_bridge_player_to_the_left
	step_down
	step_left
	step_left
	step_up
	step_left
	step_up
	step_up
	step_up
	step_up
	step_up
	step_end

.explanation_text
	ctxt "Aiuto!"

	para "Dei perfidi"
	line "scienziati hanno"
	para "scavato qui per i"
	line "fossili e ora non"
	para "posso tornare a"
	line "casa mia!"

	para "Ci sarà un modo"
	line "per togliere di"
	para "mezzo l'acqua<...>?"
	done

.first_rock_text
	ctxt "Un macigno?"

	para "Potrebbe"
	line "funzionare!"

	para "Spingilo giù!"
	sdone

.second_rock_text
	ctxt "Un altro macigno!"

	para "Vediamo se"
	line "funziona<...>"
	sdone

.both_rocks_text
	ctxt "Due macigni?"

	para "Potrebbe"
	line "funzionare!"

	para "Spingili giù"
	line "entrambi!"
	sdone

.need_another_rock_text
	ctxt "Mmm<...> un macigno"
	line "solo non basta a"
	cont "bloccare l'acqua."

	para "Magari con un"
	line "altro macigno<...>"
	done

.water_vanished_text
	ctxt "Uh, wow, l'acqua"
	line "è sparita così in"
	cont "fretta?"

	para "Non importa: sto"
	line "tornando a casa,"
	cont "mamma e papà!"
	sdone
