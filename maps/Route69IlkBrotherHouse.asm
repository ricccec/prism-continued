Route69IlkBrotherHouse_MapScriptHeader:
 ;trigger count
	db 2

	maptrigger .first_rival_event_trigger
	maptrigger GenericDummyScript
 ;callback count
	db 0

.first_rival_event_trigger
	priorityjump IlkBrothersInTrouble
	end

Route69IlkBrotherHouseStove:
	ctxt "Mmm, questa stufa"
	line "va pulita."
	done

Route69IlkBrotherHouseSink:
	ctxt "Bleah!"

	para "Lavello lurido!"
	done

Route69IlkBrotherHouseN64:
	ctxt "È un N64!"
	done

IlkBrothersInTrouble:
	musicfadeout MUSIC_RIVAL_ENCOUNTER, 8
	applymovement PLAYER, .walk_to_ilk_bro
	showemote EMOTE_SHOCK, 2, 15
	showtext .text
	dotrigger 1
	setevent EVENT_ROUTE_69_ILK_BRO_TRAPPED
	end

.walk_to_ilk_bro
	step_up
	step_up
	step_up
	turn_head_left
	step_end

.text
	ctxt "Finalmente!"

	para "Ecco la polizia!"

	para "Un momento<...>"

	para "Ma sei ancora"
	line "troppo giovane."

	para "<...>"

	para "Ti ha mandato la"
	line "polizia? Ma cosa"
	cont "gli è preso?"

	para "<...>"

	para "Oh? Ti manda il"
	line "Prof. Ilk per"
	cont "aiutarmi?"

	para "Be', allora<...>"

	para "Vedi quel tipo"
	line "là in fondo?"

	para "È entrato e vuole"
	line "prendersi il mio"
	cont "povero Bagon."

	para "Ti prego, aiuto!"
	sdone

IlkBrothersTalkToRival:
	showtext .talk_to_bagon_text
	showemote EMOTE_SHOCK, 3, 15
	faceplayer
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, .battle_lost_text
	setlasttalked 255
	loadtrainer RIVAL1, RIVAL1_1
	writecode VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	setlasttalked 3
	dontrestartmapmusic
	startbattle
	disappear 4
	setevent EVENT_RIVAL_ROUTE_69
	reloadmap
	special HealParty
	playmusic MUSIC_RIVAL_AFTER
	showtext .after_battle_text
	playmusic MUSIC_NONE
	playsound SFX_WARP_FROM
	applymovement 3, .rival_teleports
	disappear 3
	waitsfx
	playmapmusic
	spriteface 2, UP
	checkcode VAR_FACING
	sif =, RIGHT, then
		applymovement PLAYER, .walk_to_ilk_bro_facing_right
	selse
		applymovement PLAYER, .walk_to_ilk_bro
	sendif
	spriteface 2, RIGHT
	opentext
	writetext .ilk_bro_after_battle_text
	special SpecialNameRival
	clearevent EVENT_ROUTE_69_ILK_BRO_TRAPPED
	jumptext .after_naming_rival_text

.rival_teleports
	teleport_from
	remove_person
	step_end

.walk_to_ilk_bro
	step_left
	step_left
	step_left
	step_down
	step_down
	step_down
	step_left
	step_end

.walk_to_ilk_bro_facing_right
	step_left
	step_left
	step_left
	step_down
	step_down
	step_down
	step_down
	turn_head_left
	step_end

.talk_to_bagon_text
	ctxt "Ahah!"

	para "Ora sei mio<...>"

	para "<...>se non vuoi"
	line "farti male<...>"
	sdone

.before_battle_text
	ctxt "Che cosa vuoi,"
	line "mezza cartuccia?"

	para "Non ti metterai"
	line "sulla mia strada!"
	sdone

.battle_won_text
	ctxt "Questo #mon ha"
	line "bisogno di"
	cont "allenamento<...>"

	para "Lo renderò forte,"
	line "a qualunque"
	cont "costo."
	done

.battle_lost_text
	ctxt "Ah!"

	para "Patetico oltre"
	line "ogni limite!"
	done

.after_battle_text
	ctxt "Fai proprio pena."

	para "È ora di andare."

	para "Ho preso quel che"
	line "mi serviva da quel"
	cont "vecchio rudere."

	para "Ciao!"

	para "<RIVAL> usa una"
	line "Fune di Fuga."
	sdone

.ilk_bro_after_battle_text
	ctxt "Ho visto tutto!"
	line "Wow!"

	para "Hai combattuto"
	line "proprio bene!"

	para "Ti ha detto il"
	line "suo nome?"
	sdone

.after_naming_rival_text
	ctxt "<RIVAL>, eh?"

	para "Quel Larvitar con"
	line "cui hai lottato<...>"

	para "Credo sia di mio"
	line "fratello."

	para "Oh, l'hai già"
	line "incontrato?"

	para "Ti ha chiesto di"
	line "venire a vedere"
	cont "come sto?"

	para "Gentile da parte"
	line "sua."

	para "Non scordarti di"
	line "restituirgli il"
	cont "suo Larvitar."

	para "Ci tiene tanto a"
	line "quel #mon."

	para "Ah, di' a mio"
	line "cognato che aveva"
	cont "ragione."

	para "Non avrei mai"
	line "dovuto trasferirmi"
	cont "quaggiù."
	done

Route69IlkBrotherHouseIlkBrother:
	checkevent EVENT_RIVAL_ROUTE_69
	sif true
		jumptextfaceplayer .after_battling_rival
	jumptextfaceplayer .before_battling_rival

.before_battling_rival
	ctxt "Ti prego, presto!"
	done

.after_battling_rival
	ctxt "Grazie ancora per"
	line "aver fermato quel"
	cont "pazzo scatenato."

	para "Spero che il mio"
	line "Bagon stia bene<...>"
	done

Route69IlkBrotherHouse_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $9, $4, 3, ROUTE_69_SOUTH
	warp_def $9, $5, 3, ROUTE_69_SOUTH

	;xy triggers
	db 0

	;signposts
	db 5
	signpost 1, 0, SIGNPOST_TEXT, Route69IlkBrotherHouseStove
	signpost 0, 0, SIGNPOST_TEXT, Route69IlkBrotherHouseStove
	signpost 0, 1, SIGNPOST_TEXT, Route69IlkBrotherHouseSink
	signpost 1, 1, SIGNPOST_TEXT, Route69IlkBrotherHouseSink
	signpost 2, 9, SIGNPOST_TEXT, Route69IlkBrotherHouseN64

	;people-events
	db 3
	person_event SPRITE_SCIENTIST, 6, 3, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, Route69IlkBrotherHouseIlkBrother, -1
	person_event SPRITE_SILVER, 2, 8, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, IlkBrothersTalkToRival, EVENT_RIVAL_ROUTE_69
	person_event SPRITE_BAGON, 1, 8, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_ROUTE_69
