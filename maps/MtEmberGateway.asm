MtEmberGateway_MapScriptHeader:

.MapTriggers
	db 0

.MapCallbacks
	db 0

MtEmberGateway_MapEventHeader:: db 0, 0

.Warps
	db 0

.CoordEvents
	db 2
	xy_trigger 0, 5, 0, MtEmberGateway_MuteMusic
	xy_trigger 0, 5, 6, MtEmberGateway_PlayMusic

.BGEvents
	db 0

.ObjectEvents
	db 7
	person_event SPRITE_SILVER, 11, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
	person_event SPRITE_ROCK, 8, 6, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_MINER, 14, 12, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MtEmberGateway_NPC_1, -1
	person_event SPRITE_MINER, 10, 17, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, MtEmberGateway_NPC_2, -1
	person_event SPRITE_SWIMMER_GIRL, 21, 19, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 3, MtEmberGateway_Trainer_1, -1
	person_event SPRITE_FISHER, 22, 25, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 0, MtEmberGateway_Trainer_2, -1
	person_event SPRITE_SWIMMER_GUY, 19, 8, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 2, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 5, MtEmberGateway_Trainer_3, -1
	person_event SPRITE_POKE_BALL, 9, 31, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, MAX_REVIVE, EVENT_MT_EMBER_GATEWAY_ITEM_MAX_REVIVE


; ── Map events ─────────────────────────────────────────────────────────────

; ── Map callbacks ──────────────────────────────────────────────────────────

; ── Coord events ───────────────────────────────────────────────────────────

MtEmberGateway_MuteMusic:
	; Mute music when Player first enters map from west
	musicfadeout MUSIC_NONE, 8
	end
	
OBJ_RIVAL equ 2
OBJ_ROCK equ 3

MtEmberGateway_PlayMusic:
	showemote EMOTE_SHOCK, PLAYER, 32
	spriteface PLAYER, DOWN
	appear OBJ_RIVAL
	applymovement OBJ_RIVAL, .rival_walks_in
	pause 24
	cry AGGRON
	pause 8
	playsound SFX_STRENGTH
	earthquake 84
	applymovement OBJ_ROCK, .rock_smash_anim
	disappear OBJ_ROCK
	pause 32
	opentext
	writetext .rival_sees_player_text
	playmusic MUSIC_RIVAL_ENCOUNTER
	waitbutton
	closetext
	applymovement OBJ_RIVAL, .rival_walks_to_player
	dotrigger 1	; Advance map state
	fadetomapmusic 8
	end

.rock_smash_anim
	rock_smash 20
	step_end

.rival_walks_to_player
	step_up
.rival_walks_in
	step_up
	step_up
	step_end

.rival_sees_player_text
	ctxt "Bene, bene,"
	line "bene<...>"

	para "Guarda chi si"
	line "vede!"
	done

; ── BG events ──────────────────────────────────────────────────────────────

; ── NPCs ───────────────────────────────────────────────────────────────────

MtEmberGateway_NPC_1:
	ctxt "BLA"
	done

MtEmberGateway_NPC_2:
	ctxt "BLA"
	done

; ── Trainers ───────────────────────────────────────────────────────────────

MtEmberGateway_Trainer_1:
	trainer EVENT_MT_EMBER_GATEWAY_TRAINER_1, SWIMMERF, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "BLA"
	done

MtEmberGateway_Trainer_2:
	trainer EVENT_MT_EMBER_GATEWAY_TRAINER_2, FISHER, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "BLA"
	done

MtEmberGateway_Trainer_3:
	trainer EVENT_MT_EMBER_GATEWAY_TRAINER_3, SWIMMERM, 1, .before_battle_text, .defeated_text

	ctxt "BLA"
	done

.before_battle_text
	ctxt "BLA"
	done

.defeated_text
	ctxt "BLA"
	done