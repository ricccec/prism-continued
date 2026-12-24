LaurelForestPokemonOnlyPikachu:
	faceplayer
	cry PIKACHU
	opentext

	checkevent EVENT_POKEONLY_FINISHED_PIKACHU_ROOT_QUEST
	sif true, then
		scall .CheckIfMainMonIsInPikachuLine_SkipEventCheck
		sif true, then
			writetext .thanks_for_the_adventure_text
			checkevent EVENT_POKEONLY_PIKACHU_GAVE_LIGHT_BALL
			sif true
				endtext
			writetext .heres_my_light_ball_text
			jump LaurelForestPokemonOnly_PikachuTryGiveLightBallToPlayer
		sendif
	sendif

	checkevent EVENT_POKEONLY_FINISHED_PIKACHU_QUEST
	sif true, then
		scall .CheckIfMainMonIsInPikachuLine
		iftrue .pikachuAsksForAdventure
		checkevent EVENT_POKEONLY_PIKACHU_MAD
		sif true, then
			checkevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
			sif true
				jumptext .what_are_you_doing_here_text
			writetext .heres_the_junk_you_wanted_text
			jump .angryPikachuGivesCuroShard
		sendif
		checkevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
		iffalse .satisfiedPikachuGivesCuroShard
		jumptext .full_for_now_text
	sendif

	checkevent EVENT_POKEONLY_PIKACHU_DEFEATED
	sif true, then
		scall .CheckIfMainMonIsInPikachuLine
		iftrue .pikachuAsksForAdventure
		checkevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
		iffalse	.defeatedPikachuGivesCuroShard
		jumptext .after_defeated_text
	sendif

	checkevent EVENT_POKEONLY_PIKACHU_MAD
	iftrue .pikachuMadWantsBurntBerries

	checkevent EVENT_POKEONLY_PIKACHU_GAVE_OBJECTIVE
	iftrue .pikachuGaveObjective

	scall .CheckIfMainMonIsInPikachuLine
	iftrue .pikachuAsksForAdventure

	writetext .asking_for_burnt_berries_text
	yesorno
	sif true, then
		setevent EVENT_POKEONLY_PIKACHU_GAVE_OBJECTIVE
		jumptext .cant_wait_to_eat_text
	sendif
	writetext .wanna_fight_text
	writecode VAR_BATTLETYPE, BATTLETYPE_TRAP
	loadwildmon PIKACHU, 25, LIGHT_BALL, SURF, THUNDERBOLT, DOUBLE_TEAM, SIGNAL_BEAM
	startbattle
	reloadmap
	special HealParty
	scriptstartasm
	ld a, [wBattleResult]
	and $3f
	ldh [hScriptVar], a
	scriptstopasm
	sif true, then
		setevent EVENT_POKEONLY_PIKACHU_MAD
		jumptext .must_deliver_two_burnt_berries_text
	sendif
	setevent EVENT_POKEONLY_PIKACHU_DEFEATED
.defeatedPikachuGivesCuroShard
	opentext
	writetext .defeated_text
	giveitem CURO_SHARD, 1
	sif false, then
		waitbutton
		writetext .cant_give_curo_shard_nice_text
	selse
		playwaitsfx SFX_ITEM
		waitbutton
		setevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
	sendif
	closetextend

.thanks_for_the_adventure_text
	ctxt "Grazie per"
	line "l'avventura!"

	para "E quelle radici"
	line "erano squisite!"
	done

.heres_my_light_ball_text
	ctxt "Oh, vuoi la mia"
	line "Elettropalla?"

	para "Ok! Eccola qui!"
	prompt

.what_are_you_doing_here_text
	ctxt "<...>Ehm, che ci fai"
	line "ancora qui?"
	done

.heres_the_junk_you_wanted_text
	ctxt "Vuoi davvero quel"
	line "ciarpame che ho"
	cont "trovato?"

	para "E va bene, ma"
	line "solo perché sono"
	cont "gentile."
	prompt

.full_for_now_text
	ctxt "Per ora sono"
	line "sazio!"
	done

.after_defeated_text
	ctxt "Ti prego,"
	line "lasciami in pace."
	done

.asking_for_burnt_berries_text
	ctxt "Oh, ciao!"

	para "Uh<...>"

	para "Mi sa che ho una"
	line "bella fame!"

	para "Mi vai a prendere"
	line "qualcosa di buono"
	cont "da mangiare?"

	para "Ah, mangio solo"
	line "Bacche Bruc."
	done

.cant_wait_to_eat_text
	ctxt "Magnifico!"

	para "Non vedo l'ora di"
	line "mangiare, gnam!"
	done

.wanna_fight_text
	ctxt "Ok, adesso basta!"

	para "Vuoi lottare?"

	para "E lottiamo!"
	sdone

.defeated_text
	ctxt "Ok, ok, ok, scusa!"

	para "Non devi portarmi"
	line "niente<...>"

	para "Non hai infierito:"
	line "ecco una Scaglia"
	cont "Curo."
	done

.must_deliver_two_burnt_berries_text
	ctxt "EVVAI!"

	para "Se non vuoi"
	line "farti male, vedi"
	para "di portarmi due"
	line "Bacche Bruc.<...>"

	para "<...>o guai a te!"
	done

.cant_give_curo_shard_nice_text
	ctxt "Ehi, non posso"
	line "darti la Scaglia"
	para "Curo se hai la"
	line "borsa piena."
	sdone

.pikachuAsksForAdventure
	writetext -1
	writetext .adventure_request_text
	yesorno
	sif false
		jumptext .no_adventure_text
	checkcode VAR_PARTYCOUNT
	if_not_equal 1, LaurelForestPokemonOnly_NotEnoughRoomInParty
	writetext .accepted_adventure_text
	playwaitsfx SFX_CHOOSE_A_CARD
	waitbutton
	givepoke PIKACHU, 25, SITRUS_BERRY, 1, .pikachu_name, LaurelForestOTName
	disappear 9
	closetextend

.adventure_request_text
	ctxt "Che ne dici di"
	line "venire in"
	cont "avventura con me?"
	done

.accepted_adventure_text
	ctxt "Grande!"

	para "Troviamo delle"
	line "Bacche squisite!"

	para "Pikachu si"
	line "unisce alla"
	cont "squadra!"
	done

.no_adventure_text
	ctxt "Uffa, ci tenevo"
	line "tanto!"
	done

.pikachu_name
	db "Pikachu@"

.pikachuGaveObjective
	takeitem BURNT_BERRY, 1
	sif false
		jumptext .where_is_burnt_berry_text
.satisfiedPikachuGivesCuroShard
	writetext .delivered_burnt_berry_text
	giveitem CURO_SHARD, 1
	sif false, then
		waitbutton
		writetext .happy_pikachu_full_bag_text
	selse
		playwaitsfx SFX_ITEM
		waitbutton
		setevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
	sendif
	setevent EVENT_POKEONLY_FINISHED_PIKACHU_QUEST
	closetextend

.where_is_burnt_berry_text
	ctxt "Dov'è la"
	line "Bacca Bruc.?"

	para "Non la vedo."
	done

.delivered_burnt_berry_text
	ctxt "Grazie per la"
	line "Bacca Bruc.!"

	para "In cambio, ecco"
	line "una Scaglia Curo."
	done

.happy_pikachu_full_bag_text
	ctxt "Oh, hai la borsa"
	line "piena."

	para "Ti aspetto qui se"
	line "vuoi questa"
	cont "Scaglia Curo."
	sdone

.pikachuMadWantsBurntBerries
	takeitem BURNT_BERRY, 2
	sif false
		jumptext .dont_come_back_without_burnt_berries_text
	writetext .delivered_two_burnt_berries_text
.angryPikachuGivesCuroShard
	writetext .handed_over_text
	giveitem CURO_SHARD, 1
	sif false, then
		waitbutton
		writetext .angry_pikachu_cant_deliver_curo_shard_text
	selse
		playwaitsfx SFX_ITEM
		waitbutton
		setevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
	sendif
	setevent EVENT_POKEONLY_FINISHED_PIKACHU_QUEST
	closetextend

.delivered_two_burnt_berries_text
	ctxt "Finalmente!"

	para "Per stavolta ti"
	line "lascio andare, e"
	para "prenditi questo"
	line "ciarpame che ho"
	cont "trovato."
	prompt

.handed_over_text
	ctxt "Pikachu consegna"
	line "spontaneamente la"
	cont "Scaglia Curo!"
	done

.dont_come_back_without_burnt_berries_text
	ctxt "Ehi, non tornare"
	line "senza le due"
	cont "Bacche Bruc.!"
	done

.angry_pikachu_cant_deliver_curo_shard_text
	ctxt "Ehi, non posso"
	line "darti il ciarpame"
	para "se hai la borsa"
	line "piena!"
	sdone

.CheckIfMainMonIsInPikachuLine
	checkevent EVENT_POKEONLY_FINISHED_PIKACHU_ROOT_QUEST
	sif true, then
		writebyte 0
		end
	sendif
.CheckIfMainMonIsInPikachuLine_SkipEventCheck
	checkpoke PIKACHU
	writehalfword .another_pikachu_text
	sif true
		end
	checkpoke RAICHU
	writehalfword .raichu_text
	sif true
		end
	checkpoke PICHU
	writehalfword .pichu_text
	end

.another_pikachu_text
	ctxt "Wow, un altro"
	line "Pikachu!"
	prompt

.raichu_text
	ctxt "Wow, un Raichu!"
	line "Fantastico!"
	prompt

.pichu_text
	ctxt "Oh, che carino,"
	line "un piccolo Pichu!"
	prompt

LaurelForestPokemonOnly_PikachuTryGiveLightBallToPlayer:
	callasm .GiveLightBallToPlayer
	sif true
		jumptext .already_holding_item_text
	writetext .gave_light_ball_text
	playwaitsfx SFX_ITEM
	waitbutton
	setevent EVENT_POKEONLY_PIKACHU_GAVE_LIGHT_BALL
	closetextend

.GiveLightBallToPlayer:
	ld a, [wPartySpecies]
	ld hl, .PikachuSpeciesLine
	call IsInSingularArray
	ld hl, wPartyMon1Item
	jr c, .checkFirstItem
	ld hl, wPartyMon2Item
.checkFirstItem
	ld a, [hl]
	and a
	jr nz, .fail
	ld [hl], LIGHT_BALL
	xor a
.fail
	ldh [hScriptVar], a
	ret

.PikachuSpeciesLine
	db PICHU, PIKACHU, RAICHU
	db $ff

.already_holding_item_text
	ctxt "Oh, hai già un"
	line "altro strumento."

	para "Ti aspetto qui"
	line "per quando potrai"
	para "ricevere la mia"
	line "Elettropalla."
	done

.gave_light_ball_text
	text_from_ram wPartyMonNicknames
	ctxt ""
	line "riceve"
	cont "un'Elettropalla!"
	done

LaurelForestPokemonOnlyFruitTree:
	checkevent EVENT_POKEONLY_PIKACHU_IN_PARTY
	iftrue .pikachuGnawsOnRoot
	checkevent EVENT_POKEONLY_FRUIT_TREE_DEAD
	sif true
		jumptext .out_of_berries_text
	opentext
	giveitem ORAN_BERRY, 1
	writetext .picked_berry_text
	playwaitsfx SFX_ITEM
	setevent EVENT_POKEONLY_FRUIT_TREE_DEAD
	closetextend

.out_of_berries_text
	ctxt "Questo albero non"
	line "darà più"
	cont "Bacche<...>"
	done

.picked_berry_text
	ctxt "L'albero sembra"
	line "danneggiato<...>"

	para "È rimasta una"
	line "Baccarancia,"
	cont "coglila!"

	para "Hai colto la"
	line "Bacca."
	done

.pikachuGnawsOnRoot
	moveperson 9, 21, 56
	checkcode VAR_FACING
	sif =, DOWN, then
		spriteface 9, DOWN
	selse
		spriteface 9, RIGHT
	sendif
	appear 9
	cry PIKACHU
	showtext .good_fruit_tree_text
	checkcode VAR_FACING
	sif =, DOWN, then
		applymovement 9, .PikachuMovesDownAndFacesRight
	selse
		applymovement 9, .PikachuMovesRightAndFacesDown
	sendif
	showtext .look_at_root_text
	checkcode VAR_FACING
	sif =, DOWN, then
		applymovement 9, .PikachuMovesUpAndFacesRight
	selse
		applymovement 9, .PikachuMovesLeftAndFacesDown
	sendif
	faceperson PLAYER, 9
	opentext
	writetext .satisfied_from_root_text
	checkevent EVENT_POKEONLY_FINISHED_PIKACHU_QUEST
	iftrue .noCuroShard
	checkevent EVENT_POKEONLY_PIKACHU_DEFEATED
	iftrue .noCuroShard
	writetext .heres_a_curo_shard_text
	giveitem CURO_SHARD, 1
	playwaitsfx SFX_ITEM
	setevent EVENT_POKEONLY_PIKACHU_GAVE_CURO_SHARD
	writetext .something_extra_text
	jump .giveLightBall
.noCuroShard
	writetext .light_ball_substitute_reward_text
.giveLightBall
	writetext .dont_worry_text
	callasm RemoveSecondPartyMember
	scall LaurelForestPokemonOnly_PikachuTryGiveLightBallToPlayer
	setevent EVENT_POKEONLY_FINISHED_PIKACHU_ROOT_QUEST
	applymovement 9, .PikachuExitsFromRootQuest
	disappear 9
	moveperson 9, 47, 51
	appear 9
	end

.PikachuMovesDownAndFacesRight
	step_down
	turn_head_right
	step_end

.PikachuMovesRightAndFacesDown
	step_right
	turn_head_down
	step_end

.PikachuMovesUpAndFacesRight
	step_up
	turn_head_right
	step_end

.PikachuMovesLeftAndFacesDown
	step_left
	turn_head_down
	step_end

.PikachuExitsFromRootQuest
	step_left
	step_left
	step_left
	step_left
	step_left
	step_end

.good_fruit_tree_text
	ctxt "Questo sembra un"
	line "buon albero da"
	cont "frutto!"

	para "Vediamo com'è la"
	line "bacca."
	sdone

.look_at_root_text
	ctxt "Anzi, lascia"
	line "stare le bacche:"
	para "guarda che"
	line "radice!"

	para "Fammela"
	line "rosicchiare un"
	cont "attimo."

	para "<...>gnam<...>"

	para "<...>gnam<...>"

	para "<...>gnam<...>"
	sdone

.satisfied_from_root_text
	ctxt "Ok<...> sono a posto."

	para "Grazie di avermi"
	line "portato qui: ho"
	para "paura a lasciare"
	line "la mia spiaggia"
	cont "da sola."
	prompt

.heres_a_curo_shard_text
	ctxt "Ecco una Scaglia"
	line "Curo."
	sdone

.something_extra_text
	ctxt "Oh, come extra,"
	line "prenditi la mia"
	cont "Elettropalla!"
	prompt

.light_ball_substitute_reward_text
	ctxt "Mmm, ti darei una"
	line "Scaglia Curo, ma"
	para "l'unica che avevo"
	line "l'ho già data a"
	para "un altro"
	line "#mon."

	para "Oh, ho trovato!"

	para "Prenditi la mia"
	line "Elettropalla!"
	prompt

.dont_worry_text
	ctxt "Non preoccuparti,"
	line "starò bene anche"
	cont "senza."

	para "Tanto in questa"
	line "foresta lotto di"
	cont "rado."
	prompt

LaurelForestPokemonOnlyFlammableStump:
	opentext
	writetext .start_a_fire_text
	checkpokemontype FIRE
	anonjumptable
	dw .fail
	dw .ok
	dw .cancel

.fail
	jumptext .its_a_stump_text

.ok
	appear 13
	clearevent EVENT_POKEONLY_FIRE_OUT
	jumptext .fire_started_text

.cancel
	closetextend

.start_a_fire_text
	ctxt "Vuoi accendere un"
	line "fuoco qui?"
	sdone

.fire_started_text
	ctxt "Hai acceso un"
	line "fuoco ardente!"
	done

.its_a_stump_text
	ctxt "È un ceppo molto"
	line "infiammabile."
	done

LaurelForestPokemonOnlyFire:
	checkflag EVENT_POKEONLY_FIRE_OUT
	iftrue LaurelForestPokemonOnlyFlammableStump

	opentext
	writetext .use_oran_berry_text
	yesorno
	sif false
		closetextend
	takeitem ORAN_BERRY, 1
	sif false
		jumptext .you_dont_have_one_text
	writetext .burnt_berry_text
	giveitem BURNT_BERRY, 1
	closetextend

.use_oran_berry_text
	ctxt "Usare qui la"
	line "Baccarancia?"
	done

.you_dont_have_one_text
	ctxt "Non hai una"
	line "Baccarancia."
	done

.burnt_berry_text
	ctxt "La Baccarancia si"
	line "è bruciata!"
	prompt
