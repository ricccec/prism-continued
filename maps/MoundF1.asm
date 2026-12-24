MoundF1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw MAPCALLBACK_TILES, .swap_map

.swap_map
	checkevent EVENT_BLEW_UP_DYNAMITE
	sif true
		changemap MoundF1_BlownUp_BlockData
	return

MoundF1Rival:
	showtext .during_phone_call_text
	faceplayer
	showemote 3, 6, 32
	spriteface 6, 2
	opentext
	writetext .noticed_player_text
	playwaitsfx SFX_HANG_UP
	closetext
	faceplayer
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext .engaged_player_text
	loadtrainer RIVAL1, RIVAL1_2
	winlosstext .battle_won_text, 0
	startbattle
	reloadmapafterbattle
	playmusic MUSIC_RIVAL_ENCOUNTER
	showtext .after_battle_text
	applymovement 6, .leave
	special RestartMapMusic
	disappear 6
	setevent EVENT_MOUND_CAVE_RIVAL
	end

.leave
	step_left
	step_left
	step_left
	step_left
	step_left
	step_down
	step_down
	step_down
	step_end

.during_phone_call_text
	ctxt "Non ti sento<...>"

	para "OK, ora ti sento."

	para "Va bene, dove devo"
	line "andare?"
	sdone

.noticed_player_text
	ctxt "<...>"

	para "Ti richiamo."
	done

.engaged_player_text
	ctxt "Ti avevo detto di"
	line "starmi alla larga."

	para "Non sai seguire"
	line "neanche un ordine"
	cont "semplice?"

	para "<...>"

	para "È ora di vedere se"
	line "i miei nuovi"
	para "#mon sanno"
	line "fare a fettine la"
	cont "tua squadra!"
	sdone

.battle_won_text
	ctxt "E questo a che"
	line "pro, eh?"
	done

.after_battle_text
	ctxt "Questi parassiti"
	line "sono solo una"
	cont "perdita di tempo."

	para "Ora vado a cercare"
	line "nuovi #mon"
	para "adatti alle mie"
	line "esigenze."

	para "<...>"

	para "Quali sono?"

	para "Ah! Non sono"
	line "affari tuoi."
	sdone

MoundF1DynamiteGuy:
	opentext
	checkevent EVENT_SPOKE_DYNAMITE_GUY
	sif false, then
		writetext .intro_text
		setevent EVENT_SPOKE_DYNAMITE_GUY
	sendif
	takeitem DYNAMITE, 5
	sif false, then
		checkitem POKE_BALL
		sif true, then
			writetext .theres_dynamite_left_text
			jumptext .still_waiting_text
		selse
			writetext .no_balls_text
			verbosegiveitem POKE_BALL, 3
			closetextend
		sendif
	sendif
	giveitem DYNAMITE, 5
	writetext .need_fire_mon_text
	findpokemontype FIRE
	waitbutton
	sif false
		closetextend
	getpartymonname 0
	writetext .try_mon_text
	addvar -1
	copyvartobyte wCurPartyMon
	yesorno
	closetext
	sif false
		end
	fieldmovepokepic
	showtext .lit_the_fuse_text
	applymovement PLAYER, .player_steps_aside
	applymovement 3, .guy_steps_aside
	applymovement 3, .guy_moves_back
	showemote EMOTE_SHOCK, PLAYER, 32
	applymovement PLAYER, .player_moves_back
	changemap MoundF1_BlownUp_BlockData
	playsound SFX_EGG_BOMB
	earthquake 24
	playsound SFX_EGG_BOMB
	earthquake 24
	playsound SFX_EGG_BOMB
	earthquake 24
	playsound SFX_EGG_BOMB
	earthquake 24
	spriteface 3, UP
	spriteface PLAYER, LEFT
	loademote EMOTE_HAPPY
	showemote EMOTE_HAPPY, 3, 32
	showtext .after_blowing_up_text
	playsound SFX_JUMP_OVER_LEDGE
	applymovement 3, .guy_leaves
	takeitem DYNAMITE, 5
	disappear 3 ; sets EVENT_BLEW_UP_DYNAMITE
	end

.player_steps_aside
	step_right
	step_end

.guy_moves_back
	run_step_down
	run_step_down
	run_step_right
	run_step_right
	run_step_right
	run_step_right
	run_step_right
	run_step_right
	run_step_up
	run_step_right
	run_step_right
	run_step_down
	step_end

.player_moves_back
	run_step_down
	run_step_down
	run_step_right
	run_step_right
	run_step_right
	run_step_right
	run_step_right
	run_step_up
	run_step_right
	run_step_right
	run_step_right
	step_end

.guy_leaves
	jump_step_left
	run_step_left
	run_step_left
	hide_person
	step_down
	step_down
	step_down
.guy_steps_aside
	step_down
	step_end

.intro_text
	ctxt "Ah, salve!"

	para "Vorrei andarmene"
	line "da questo posto."

	para "Però<...>"

	para "Queste rocce"
	line "bloccano l'uscita."

	para "Mi manca poca"
	line "dinamite per far"
	para "fuori quei dannati"
	line "massi: me ne"
	para "servono altri"
	line "cinque candelotti"
	cont "per levarli<...>"

	para "Per sempre. Ehehe."
	sdone

.theres_dynamite_left_text
	ctxt "Hmm. Se non"
	line "sbaglio, dovrebbe"
	para "esserci ancora"
	line "della dinamite."

	para "È sparsa nei piani"
	line "più in basso."

	para "Però ci gironzola"
	line "un branco di tizi"
	cont "multicolori."

	para "Se vuoi darmi una"
	line "mano e occuparti"
	para "di loro, fai"
	line "pure."
	sdone

.still_waiting_text
	ctxt "Aspetto ancora la"
	line "dinamite."

	para "Mi servono 5"
	line "candelotti per"
	cont "aprirci la via."
	done

.no_balls_text
	ctxt "Non hai nessuna"
	line "#ball?"

	para "Beh<...>"

	para "Per superare la"
	line "grotta ti servono"
	para "#mon di tipo"
	line "Elettro e Fuoco."

	para "Tieni."

	para "Eccoti un paio di"
	line "#ball!"
	sdone

.need_fire_mon_text
	ctxt "Ottimo, hai tutti"
	line "i candelotti!"

	para "Però serve del"
	line "fuoco vero per"
	para "accendere la"
	line "miccia."

	para "Magari un #mon"
	line "o una mossa di"
	cont "tipo Fuoco<...>"
	done

.try_mon_text
	ctxt "Provare con"
	line "<STRBF2>?"
	done

.lit_the_fuse_text
	ctxt "Bene, la miccia è"
	line "accesa! Mettiamoci"
	cont "al riparo!"
	sdone

.after_blowing_up_text
	ctxt "Evviva!"

	para "Sono libero!"

	para "Grazie, giovane."
	sdone

MoundF1_BlownUp_BlockData: INCBIN "./maps/blk/MoundF1_BlownUp_BlockData.ablk.lz"

MoundF1_MapEventHeader:: db 0, 0

.Warps: db 7
	warp_def 25, 17, 3, ROUTE_73
	warp_def 43, 3, 3, MOUND_F1
	warp_def 89, 3, 2, MOUND_F1
	warp_def 59, 17, 5, MOUND_F1
	warp_def 5, 15, 4, MOUND_F1
	warp_def 13, 17, 1, MOUND_B3F
	warp_def 49, 9, 1, MOUND_B1F

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 7
	person_event SPRITE_POKE_BALL, 31, 15, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_AERIAL_ACE, 0, EVENT_MOUND_CAVE_TM43
	person_event SPRITE_R_HIKER, 2, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, MoundF1DynamiteGuy, EVENT_BLEW_UP_DYNAMITE
	person_event SPRITE_POKE_BALL, 73, 14, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, MINING_PICK, EVENT_MOUND_F1_ITEM_MINING_PICK
	person_event SPRITE_ROCK, 37, 11, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_SILVER, 27, 11, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, MoundF1Rival, EVENT_MOUND_CAVE_RIVAL
	person_event SPRITE_POKE_BALL, 60, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_PROTECT, 0, EVENT_MOUND_CAVE_TM17
	person_event SPRITE_POKE_BALL, 87, 8, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, SUPER_POTION, EVENT_MOUND_F1_ITEM_SUPER_POTION
