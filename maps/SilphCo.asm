SilphCo_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

DEF SILPH_CO_BLUE_ENTRANCE			EQU 6
DEF SILPH_CO_SECURITY_OFFICER		EQU 7
DEF SILPH_CO_WORKER					EQU 8
DEF SILPH_CO_BLUE_FIRST_FLOOR		EQU 4

SilphCoWorker:
	ctxt "Slacking off is"
	line "bad. I love work!"
	done

SilphCoSecurityOfficer:
	ctxt "Sorry, I can't let"
	line "you up here."
	done

SilphCoBasementGuard:
	ctxt "You're not allowed"
	line "down here."
	done

SilphCoReceptionist:
	checkevent EVENT_MET_BLUE
	sif true
		jumptext .generic_welcome_text
	setevent EVENT_MET_BLUE
	showtext .first_welcome_text
	spriteface PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 32
	appear SILPH_CO_BLUE_ENTRANCE
	applymovement SILPH_CO_BLUE_ENTRANCE, .blue_appears
	spriteface SILPH_CO_BLUE_ENTRANCE, LEFT
	showtext .blue_introduction_text
	disappear SILPH_CO_SECURITY_OFFICER
	follow SILPH_CO_BLUE_ENTRANCE, PLAYER
	applymovement SILPH_CO_BLUE_ENTRANCE, .blue_chases_after_employee
	stopfollow
	warpfacing UP, SILPH_CO, 7, 39
	clearevent EVENT_BLUE_ON_FIRST_FLOOR
	showtext .master_ball_project_explanation_text
	showemote EMOTE_QUESTION, 4, 32
	spriteface PLAYER, LEFT
	spriteface 4, RIGHT
	jumptext .find_celio_text

.blue_appears
	step_left
	step_left
	step_left
	step_down
	step_left
	step_left
	step_end

.blue_chases_after_employee
	step_right
	step_right
	step_right
	step_up
	rept 7
		step_right
	endr
	step_up
	step_up
	step_up
	step_end

.generic_welcome_text
	ctxt "Welcome to Silph"
	line "Co."
	done

.first_welcome_text
	ctxt "Welcome to Silph"
	line "Co."

	para "I'm afraid we don't"
	line "offer tours, so I'm"
	para "going to have to"
	line "ask you to<...>"

	para "???: Wait, don't"
	line "leave just yet!"
	sdone

.blue_introduction_text
	ctxt "Allow me to intro-"
	line "duce myself<...>"

	para "My name's Mr. Oak."

	para "I've heard about"
	line "you before<...>"

	para "Lance is your"
	line "father, right?"

	para "After I fought"
	line "him, I became the"
	para "Champion for a"
	line "short time, until"
	para "that Red got in"
	line "the way."

	para "While I still"
	line "battle on the"
	para "side, I've become"
	line "more interested in"
	para "developing"
	line "environmentally-"
	cont "friendly projects."

	para "I studied abroad"
	line "in Kalos, and,"
	para "when I returned, I"
	line "was offered this"
	cont "position."

	para "Gramps had some"
	line "pretty strong"
	cont "connections!"

	para "Come, let me show"
	line "you my latest"
	cont "project."
	sdone

.master_ball_project_explanation_text
	ctxt "We've gone through"
	line "several prototypes"
	para "while trying to"
	line "develop the"
	cont "perfect #ball."

	para "When I took over,"
	line "I made the company"
	para "environmentally"
	line "friendly."

	para "It delayed the"
	line "retail version of"
	cont "the Master Ball."

	para "However, I think"
	line "that we're finally"
	cont "there!"

	para "We finished the"
	line "first retail"
	para "version of this"
	line "ball, and<...>"
	sdone

.find_celio_text
	ctxt "Wait<...> this isn't"
	line "right."

	para "It's missing a"
	line "chip<...>"

	para "<PLAYER>, is it?"

	para "I'm sorry, but<...>"

	para "Well, the person"
	line "in charge of the"

	para "project is a good"
	line "friend of mine."

	para "He lives in One"
	line "Island, south of "
	cont "Mt. Ember."

	para "Can you please"
	line "help us with this?"

	para "If you find him, I"
	line "might make it"
	cont "worth your while."
	done

SilphCoBlue:
	faceplayer
	opentext
; Blue beaten?
	checkevent EVENT_WON_AGAINST_BLUE
	sif true
		jumptext .already_battled_text
; Masterball created?
	checkevent EVENT_CREATED_MASTERBALL
	iftrue .blueWantsToBattle
; Seeking out Silph worker?
	checkevent EVENT_SEEKING_OUT_SILPH_WORKER
	sif true
		jumptext .please_find_guy_text
; Celio already met?
	checkevent EVENT_MET_CELIO
	sif false
		jumptext .please_find_celio_text
; Blue asks you to find employee
	setevent EVENT_SEEKING_OUT_SILPH_WORKER
	writetext .blue_shock
	showemote EMOTE_SHOCK, 4, 32
	writetext .after_meeting_celio
	jumptext .please_find_guy_text

.blueWantsToBattle
	writetext .want_to_battle_text
	yesorno
	sif false
		closetextend
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer BLUE, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	setevent EVENT_WON_AGAINST_BLUE
	jumptext .after_battle_text

.please_find_celio_text
	ctxt "Please meet my"
	line "friend on One"
	cont "Island."
	
	para "He's the only one"
	line "who can fix this!"
	done

.blue_shock
	ctxt "<PLAYER>, have"
	line "you<...>"
	sdone

.after_meeting_celio
	ctxt "That's it! That's"
	line "the missing chip!"

	para "Now we have"
	line "everything we need"
	para "to build the first"
	line "Master Ball!"

	para "<...>"

	para "One last thing,"
	line "though."
	sdone

.please_find_guy_text
	ctxt "The guy in charge"
	line "of the project is"
	cont "out on his break."

	para "I'm sorry, but"
	line "could you please"
	cont "go look for him?"

	para "He's probably"
	line "somewhere in"
	cont "Saffron City."
	done

.want_to_battle_text
	ctxt "Oh, hey, are you"
	line "up for a battle?"
	done

.before_battle_text
	ctxt "Let's do it!"
	sdone

.battle_won_text
	ctxt "Wow, you're really"
	line "something else!"
	done

.after_battle_text
	ctxt "You're really"
	line "strong; it's very"
	para "noble how you"
	line "treat your"
	cont "#mon."

	para "If you want, I'll"
	line "let you have"
	para "access to the"
	line "basement."

	para "That's where we"
	line "grow the apricorns"
	para "to make Master"
	line "Balls."

	para "Only the most"
	line "skilled of ball"
	para "makers can even"
	line "have a chance at"
	para "making Master"
	line "Balls."

	para "The fruit tree is"
	line "almost extinct, so"
	para "we need to make"
	line "sure that only"
	para "trustworthy people"
	line "handle it."
	done

.already_battled_text
	ctxt "Thank you again"
	line "for that great"
	cont "battle!"

	para "I need to refine"
	line "my skills."

	para "I've always wanted"
	line "to visit Alola's"
	cont "battle tree."

	para "I'd be able to"
	line "practice against"
	para "all sorts of"
	line "trainers there!"
	done

SilphCo_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 7
	warp_def $7, $2, 8, SAFFRON_CITY
	warp_def $7, $3, 8, SAFFRON_CITY
	warp_def $0, $e, 4, SILPH_CO
	warp_def $e, $d, 3, SILPH_CO
	warp_def $e, $b, 6, SILPH_CO
	warp_def $20, $b, 5, SILPH_CO
	warp_def $6, $f, 1, SILPH_CO_B1F

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 7
	person_event SPRITE_OFFICER, 6, 15, $2, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SilphCoBasementGuard, EVENT_WON_AGAINST_BLUE
	person_event SPRITE_OFFICER, 32, 13, $3, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, SilphCoSecurityOfficer, -1
	person_event SPRITE_BLUE, 39, 6, $7, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SilphCoBlue, -1
	person_event SPRITE_RECEPTIONIST, 2, 3, $6, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SilphCoReceptionist, -1
	person_event SPRITE_BLUE, 3, 9, $6, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_BLUE_ON_FIRST_FLOOR
	person_event SPRITE_OFFICER,  1, 14, $2, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SilphCoSecurityOfficer, EVENT_MET_BLUE
	person_event SPRITE_YOUNGSTER, 39, 8, $7, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SilphCoWorker, EVENT_NOT | EVENT_CREATED_MASTERBALL
	