LaurelForestPokemonOnlyBrainwashedCharizard:
	faceplayer
	cry CHARIZARD
	opentext
	writetext .not_in_its_right_mind_text
	takeitem CURO_SHARD, 3
	sif true, then
		writetext .placed_curo_shards_text
		closetext
		playsound SFX_METRONOME
	selse
		writetext .fight_text
		yesorno
		closetext
		sif false
			end
		writecode VAR_BATTLETYPE, BATTLETYPE_TRAP
		loadwildmon CHARIZARD, 65
		startbattle
		reloadmapafterbattle
		playsound SFX_RUN
	sendif
	applymovement 2, .leave
	disappear 2
	setevent EVENT_POKEONLY_BRAINWASHED_CHARIZARD
	end

.leave
	return_dig 73
	step_end

.not_in_its_right_mind_text
	ctxt "<...>"

	para "Grrr<...>"

	para "Non sembra essere"
	line "in sé<...>"

	para "Chissà cosa gli"
	line "è successo."
	sdone

.placed_curo_shards_text
	ctxt "Metti tre Scaglie"
	line "Curo sulla testa"
	cont "di Charizard."

	para "Gruhh<...> Cosa?"

	para "Dove sono?"

	para "Chi sei?"

	para "Sono stato qui"
	line "fermo tutto il"
	cont "giorno?"

	para "È semplicemente"
	line "inaccettabile!"

	para "Ho un sacco di"
	line "cose da fare!"
	sdone

.fight_text
	ctxt "Vuoi lottare con"
	line "questo"
	cont "Charizard?"
	done
