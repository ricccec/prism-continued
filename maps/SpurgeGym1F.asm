SpurgeGym1F_MapScriptHeader:
 ;trigger count
	db 2
	maptrigger .gym_entering_trigger
	maptrigger GenericDummyScript

 ;callback count
	db 0

.gym_entering_trigger
	priorityjump .Script
	end

.Script
	checkevent EVENT_ENTERED_SPURGE_GYM
	clearevent EVENT_ENTERED_SPURGE_GYM
	sif true, then
		checkevent EVENT_SPURGE_GYM_B1F_DYNAMITE
		sif true, then
			checkevent EVENT_SPURGE_GYM_SMASHROCK
			sif false
				takeitem DYNAMITE, 1
		sendif
		callasm UnhideParty
		applymovement 2, .leader_approaches_player
		faceperson PLAYER, LEFT
		showtext .forfeit_text
		applymovement 2, .leader_moves_back
	sendif
	dotrigger 1
	end

.leader_approaches_player
	step_down
	step_end

.leader_moves_back
	step_up
	step_end

.forfeit_text
	ctxt "Non te la senti?"

	para "Riprenditi i tuoi"
	line "#mon, allora."
	cont "Peccato."

	para "Torna quando"
	line "sarai più forte."
	sdone

SpurgeGymSign:
	ctxt "Palestra di"
	line "Spurge"

	para "Capopalestra:"
	line "Bruce"
	done

SpurgeGym1FLeader:
	faceplayer
	checkevent EVENT_SPURGE_GYM_DEFEATED
	sif true
		jumptext .already_defeated_text
	checkcode VAR_PARTYCOUNT
	sif !=, 6
		jumptext .less_than_six_mons_text
	callasm .CheckPartyForEggs
	sif false
		jumptext .have_egg_text
	showtext .introduction_text
	playsound SFX_ENTER_DOOR
	changeblock 4, 2, $17
	reloadmappart
	pause 16
	blackoutmod SPURGE_GYM_1F
	special HealParty
	callasm SpurgeHidePokemon
	setevent EVENT_ENTERED_SPURGE_GYM
	clearevent EVENT_SPURGE_GYM_POKEMON_1
	clearevent EVENT_SPURGE_GYM_POKEMON_2
	clearevent EVENT_SPURGE_GYM_POKEMON_3
	clearevent EVENT_SPURGE_GYM_POKEMON_4
	clearevent EVENT_SPURGE_GYM_POKEMON_5
	clearevent EVENT_SPURGE_GYM_POKEMON_6
	clearevent EVENT_SPURGE_GYM_B1F_CADENCE
	clearevent EVENT_SPURGE_GYM_B1F_JOSIAH
	clearevent EVENT_SPURGE_GYM_B1F_EDISON
	clearevent EVENT_SPURGE_GYM_B1F_RINJI
	clearevent EVENT_SPURGE_GYM_PUSHROCK
	clearevent EVENT_SPURGE_GYM_B1F_DYNAMITE
	clearevent EVENT_SPURGE_GYM_SWITCH_ENABLED
	clearevent EVENT_SPURGE_GYM_SMASHROCK
	applymovement PLAYER, .hide_player
	warp SPURGE_GYM_B1F, 20, 36
	warpsound
	applymovement PLAYER, .sky_fall
	domaptrigger SPURGE_GYM_1F, 0
	jumptext .instructions_text

.CheckPartyForEggs:
	ld hl, wPartySpecies
	xor a
	ldh [hScriptVar], a
.loop
	ld a, [hli]
	cp EGG
	ret z
	inc a
	jr nz, .loop
	inc a
	ldh [hScriptVar], a
	ret

.hide_player
	skyfall_top
	step_end

.sky_fall
	skyfall
	step_end

.less_than_six_mons_text
	ctxt "Spiacente, questa"
	line "Palestra richiede"
	para "una squadra"
	line "completa di sei."

	para "Torna con una"
	line "squadra piena e"
	cont "ne riparliamo."

	para "E niente Uova in"
	line "squadra, per"
	cont "favore."

	para "Fidati, è per il"
	line "tuo bene."
	done

.have_egg_text
	ctxt "Spiacente, le"
	line "Uova non sono"
	cont "ammesse qui."

	para "Se vuoi sfidare"
	line "la Palestra,"
	para "torna senza Uova"
	line "in squadra."
	done

.introduction_text
	ctxt "Benvenuto,"
	line "Allenatore!"

	para "Vuoi lottare per"
	line "la Medaglia Naljo?"

	para "<...>"

	para "Beh, io no."
	sdone

.instructions_text
	ctxt "Le cose stanno"
	line "così."

	para "Ho preso tutti i"
	line "tuoi #mon."

	para "Quando li avrai"
	line "trovati tutti,"
	cont "vieni da me."

	para "Allora vedrò se"
	line "meriti davvero la"
	cont "mia Medaglia."
	done

.already_defeated_text
	ctxt "Ora che hai la"
	line "Medaglia Naljo,"
	para "potrai gareggiare"
	line "nella Lega di"
	cont "Rijon!"

	para "Per arrivarci,"
	line "vai ai Moli di"
	para "Acania e dirigiti"
	line "a est."

	para "Raggiungerai il"
	line "Confine Naljo,"
	para "dove potrai"
	line "entrare nelle"
	cont "Caverne Seneca."

	para "Da lì in poi,"
	line "dovrai contare"
	para "sulle tue sole"
	line "capacità per"
	para "attraversarle e"
	line "raggiungere la"
	cont "Lega Rijon."

	para "Tieni duro!"
	done

SpurgeGym1F_MapEventHeader:: db 0, 0

.Warps: db 2
	warp_def 13, 4, 6, SPURGE_CITY
	warp_def 13, 5, 6, SPURGE_CITY

.CoordEvents: db 0

.BGEvents: db 2
	signpost 11, 2, SIGNPOST_TEXT, SpurgeGymSign
	signpost 11, 7, SIGNPOST_TEXT, SpurgeGymSign

.ObjectEvents: db 1
	person_event SPRITE_BRUCE, 2, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SpurgeGym1FLeader, -1
