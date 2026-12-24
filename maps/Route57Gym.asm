Route57Gym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route57GymInsideSign:
	ctxt "Palestra di"
	line "Equality River"

	para "Capopalestra: Joe"
	done

Route57GymLeader:
	faceplayer
	opentext
	checkflag ENGINE_WHITEBADGE
	sif true
		jumptext .already_defeated_text
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL ;no pun intended
	loadtrainer JOE, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	setflag ENGINE_WHITEBADGE
	playmusic MUSIC_JOHTO_GYM
	writetext .after_badge_text
	givetm TM_HYPER_BEAM + RECEIVED_TM
	jumptext .after_TM_text

.before_battle_text
	ctxt "Salve, mi chiamo"
	line "Joe, Capopalestra"
	para "di tipo Normale"
	line "di Rijon!"

	para "Sono così normale"
	line "che tutte le"
	para "persone anormali"
	line "hanno lasciato la"
	cont "mia Palestra."

	para "Ora è tutta mia e"
	line "molto normale."

	para "Allora, tutto"
	line "pronto per una"
	cont "Lotta Normale?"
	sdone

.battle_won_text
	ctxt "Non è normale!"

	para "Stai uccidendo le"
	line "mie vibrazioni"
	cont "normali!"

	para "Prendi questa"
	line "Medaglia e"
	cont "vattene!"
	done

.received_badge_text
	ctxt "<PLAYER> riceve"
	line "la Medaglia"
	cont "Bianca."
	done

.after_badge_text
	ctxt "Portati a casa un"
	line "po' di normalità!"
	sdone

.after_TM_text
	ctxt "La MT15 è Iper"
	line "Raggio!"

	para "Un attacco forte,"
	line "ma normale!"
	done

.already_defeated_text
	ctxt "Sto facendo il"
	line "normale!"
	done

Route57Gym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $13, $a, 2, ROUTE_57
	warp_def $13, $b, 2, ROUTE_57

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 17, 8, SIGNPOST_TEXT, Route57GymInsideSign
	signpost 17, 13, SIGNPOST_TEXT, Route57GymInsideSign

	;people-events
	db 1
	person_event SPRITE_JOE, 16, 10, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, Route57GymLeader, -1
