MtEmberSmallRoom_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw MAPCALLBACK_TILES, .remove_stones

; ***** Map callbacks *****
.remove_stones
	checkevent EVENT_KINDLE_ROAD_UNLOCKED
	sif true
		changeblock 2, 2, $6
	return

MtEmberSmallRoomNPC:
	checkevent EVENT_KINDLE_ROAD_UNLOCKED
	sif true, then
		; Dynamite guy fight
		opentext
		writetext .dynamite_fight
		loadtrainer MINER, 7
		winlosstext .dynamite_lost_text, 0
		startbattle
		reloadmapafterbattle
		showtext .dynamite_leaves
		applymovement 2, .dynamite_walks_away
		playsound SFX_ENTER_DOOR
		disappear 2		; Set EVENT_EMBER_DYNAMITE_GUY_LEFT
		end
	sendif
	; Dynamite guy blocks path
	checkevent EVENT_EMBER_DYNAMITE_GUY
	sif false, then
		; First encounter
		opentext
		writetext .intro_text
		setevent EVENT_EMBER_DYNAMITE_GUY
		closetext
		spriteface 2, LEFT
		pause 32
		spriteface 2, RIGHT
	sendif
	opentext
	writetext .road_is_blocked_text
	checkevent EVENT_MET_BLUE
	sif false, then
		closetextend
	sendif
	writetext .lit_the_fuse_text
	closetext
	; Before the explosion sequence
	spriteface 2, DOWN
	pause 48
	spriteface 2, RIGHT
	opentext
	writetext .should_leave
	closetext
	showemote EMOTE_SHOCK, PLAYER, 32
	applymovement PLAYER, .player_moves_back
	spriteface PLAYER, LEFT
	pause 32
	; Countdown
	opentext
	writetext .r_u_ready
	pause 32
	writetext .three
	pause 24
	writetext .two
	pause 24
	writetext .one
	pause 64
	closetext
	; Ka-Boom!!!
	playsound SFX_EGG_BOMB
	earthquake 24
	playsound SFX_EGG_BOMB
	earthquake 24
	playsound SFX_EGG_BOMB
	earthquake 24
	playsound SFX_EGG_BOMB
	earthquake 24
	changeblock 2, 2, $6	; Remove stone
	setevent EVENT_KINDLE_ROAD_UNLOCKED
	end

.r_u_ready
	ctxt "Ci siamo?"
	done
.three
	ctxt "Tre..."
	done
.two
	ctxt "Due..."
	done
.one
	ctxt "Uno..."
	done

.player_moves_back
	run_step_right
	run_step_right
	run_step_down
	run_step_down
	run_step_right
	run_step_right
	run_step_right
	run_step_right
	run_step_up
	step_end

.should_leave
	ctxt "Meglio se ti"
	line "allontani..."
	sdone

.intro_text
	ctxt "Ehi, ti ricordi"
	line "di me?"

	para "Sto cercando di"
	line "andare a Via"
	cont "Tizzone."

	para "Però questa"
	line "roccia è proprio"
	cont "dura."
	sdone

.road_is_blocked_text
	ctxt "Mi spiace, non"
	line "c'è modo di"

	para "arrivare"
	line "dall'altra parte."
	sdone

.lit_the_fuse_text
	ctxt "<...>"

	para "Quindi sei in"
	line "missione speciale"
	cont "e devi arrivare"
	cont "a Primisola?"

	para "Beh, questo"
	line "cambia le cose<...>"

	para "A dirla tutta, ho"
	line "ancora un"

	para "candelotto di"
	line "dinamite dalla"
	cont "scorsa volta."

	para "Facciamo saltare"
	line "tutto!"
	sdone

.dynamite_fight
	ctxt "Beh, è stato"
	line "uno spasso!"

	para "Prima che tu vada"
	line "a Via Tizzone<...>"

	para "Che ne dici di"
	line "una lotta <PKMN>?"
	sdone

.dynamite_lost_text
	ctxt "Woah!"
	done

.dynamite_leaves
	ctxt "Te la cavi"
	line "proprio bene."

	para "Vieni a trovare"
	line "me e mia moglie"
	cont "a Kin Island!"
	sdone

.dynamite_walks_away
	step_left
	step_down
	step_down
	step_end

; ***** Event header *****
MtEmberSmallRoom_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $4, $0a, 4, MT_EMBER_ROOM_1
	warp_def $5, $3, 1, MT_EMBER_WEST
	warp_def $5, $2, 1, MT_EMBER_WEST

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_MINER, 3, 4, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, MtEmberSmallRoomNPC, EVENT_EMBER_DYNAMITE_GUY_LEFT