Route52Gate_MapScriptHeader:

.MapTriggers
	db 0

.MapCallbacks
	db 0

Route52Gate_MapEventHeader: db 0, 0

.Warps
	db 3
	warp_def $0, $5, 5, HAYWARD_CITY
	warp_def $7, $4, 1, ROUTE_52
	warp_def $7, $5, 1, ROUTE_52

.CoordEvents
	db 1
	xy_trigger -1, 1, 5, Route52Gate_BurglarSendsYouBack

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_BURGLAR, 5, 1, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, ObjectEvent, EVENT_CREATED_MASTERBALL

; ── Coord events ───────────────────────────────────────────────────────────

Route52Gate_BurglarSendsYouBack:
	checkevent EVENT_CREATED_MASTERBALL
	sif true
		end
	showemote EMOTE_SHOCK, 2, 16
	applymovement 2, .burglar_walks_to_player
	spriteface 2, UP
	opentext
	writetext .burglar_text
	; Burglar choices menu
	loadmenudata .burglar_menu_header
	verticalmenu
	closewindow
	sif =, 1, then
		writetext .player_gave_money
	selse
		writetext .player_refuses
	sendif
	closetext
	playsound SFX_KARATE_CHOP
	applymovement PLAYER, .player_pushed
	waitsfx
	warpfacing DOWN, HAYWARD_CITY, 16, 33
	end

.burglar_walks_to_player
	rept 4
	step_right
	endr
	rept 3
		step_up
	endr
	step_end

.burglar_text
	ctxt "Where d'ya think"
	line "you're going?"

	para "Road's closed!"

	para "Unless ya wanna"
	line "pay the toll<...>"

	done

.player_gave_money
	ctxt "Y'know what?"
	line "Keep your money!"
	cont "I ain't takin' it!"

	sdone

.player_refuses
	ctxt "Then get lost!"

	sdone

.player_pushed
	fix_facing
	jump_step_up
	remove_fixed_facing
	step_end

.burglar_menu_header
	db $40 ;flags
	db 6, 3 ;start coordinates; 
	db 11, 19 ;end coordinates, next to the dialogue corner
	dw .burglar_menu_options
	db 1 ;default option
.burglar_menu_options
	db $80 ;print the text one tile to the right of the border
	db 2 ;option count
	db "Give 'em ¥9999@"
	db "No thanks@"