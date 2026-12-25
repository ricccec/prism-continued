AzaleaKurt_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_TILES, .open_basement

.open_basement
	checkevent EVENT_UNLOCK_KURT_CHAMBER
	sif true
		changeblock 14, 4, $1e
	return

AzaleaKurtBallMakingTools:
	farjump BallMakingScript

AzaleaKurtKurt:
	ctxt "Salve, sono Kurt."

	para "Ai miei tempi"
	line "facevo # Ball"
	cont "giorno e notte."

	para "Ora, invece<...>"

	para "Ma puoi fartene"
	line "una da te."

	para "Gli attrezzi sono"
	line "sul tavolo qui a"
	para "destra. Vedrai"
	line "che te la"
	cont "caverai."
	done

AzaleaKurtGranddaughter:
	faceplayer
	opentext
	copybytetovar wBallMakingLevel
	sif <, 35
		jumptext .low_level_text
	checkevent EVENT_UNLOCK_KURT_CHAMBER
	sif true
		jumptext .already_unlocked_basement_text
	writetext .before_unlocking_basement_text
	follow 2, PLAYER
	closetext
	checkcode VAR_FACING
	sif =, UP, then
		applymovement 2, .movement_facing_up
	selse
		applymovement 2, .movement_not_facing_up
	sendif
	stopfollow
	playsound SFX_ENTER_DOOR
	changeblock 14, 4, $1e
	setevent EVENT_UNLOCK_KURT_CHAMBER
	jumptext .unlocked_basement_text

.movement_facing_up
	slow_step_right
	slow_step_down
	slow_step_right
	slow_step_right
	slow_step_right
	slow_step_right
	turn_head_left
	step_end

.movement_not_facing_up
	slow_step_down
	slow_step_right
	slow_step_right
	slow_step_right
	slow_step_right
	slow_step_right
	turn_head_left
	step_end

.low_level_text
	ctxt "Il nonno faceva"
	line "# Ball a tutti,"
	para "finché non gli è"
	line "venuta l'artrite."

	para "Ora insegna agli"
	line "altri come"
	cont "costruirle."
	done

.before_unlocking_basement_text
	ctxt "Wow, sai già fare"
	line "le Friend Ball?"

	para "Non dovrei"
	line "mostrartelo<...> ma"
	cont "seguimi."
	sdone

.unlocked_basement_text
	ctxt "In cantina ci"
	line "sono attrezzi per"
	para "costruire alcune"
	line "delle Ball più"
	cont "rare."

	para "Sono difficili da"
	line "fare: non sempre"
	cont "ci riuscirai."

	para "Ma più sali di"
	line "livello, più"
	para "diventa facile"
	line "costruirle."
	done

.already_unlocked_basement_text
	ctxt "Magari potrai"
	line "portare avanti"
	cont "l'opera del nonno."

	para "Io credo in te!"
	done

AzaleaKurt_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $7, $3, 3, AZALEA_TOWN
	warp_def $7, $4, 3, AZALEA_TOWN
	warp_def $5, $f, 1, AZALEA_KURT_BASEMENT

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 2, 14, SIGNPOST_READ, AzaleaKurtBallMakingTools

.ObjectEvents
	db 2
	person_event SPRITE_LASS, 4, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, AzaleaKurtGranddaughter, -1
	person_event SPRITE_KURT, 2, 3, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaKurtKurt, -1
