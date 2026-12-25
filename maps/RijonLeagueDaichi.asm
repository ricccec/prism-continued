RijonLeagueDaichi_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RijonLeagueDaichi_Daichi:
	faceplayer
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	checkcode VAR_BADGES
	sif >, 19, then
		loadtrainer DAICHI, 2
	selse
		loadtrainer DAICHI, 1
	sendif
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	playsound SFX_JUMP_KICK
	applymovement 2, .vanish
	disappear 2
	end

.vanish
	teleport_from
	remove_person
	step_end

.before_battle_text
	ctxt "Il suolo che"
	line "calpestiamo è"
	para "stato di molti"
	line "venuti prima di"
	cont "noi."

	para "C'erano sfidanti"
	line "e campioni prima"
	para "di noi due, e"
	line "quando non ci"
	para "saremo più ce ne"
	line "saranno altri."

	para "La nostra"
	line "esistenza sembra"
	para "insignificante in"
	line "confronto al suolo"
	para "senza tempo sotto"
	line "i nostri piedi."

	para "Essere saldi come"
	line "la terra è essere"
	cont "eterni."

	para "Essere saldi è"
	line "cambiare la natura"
	para "della nostra"
	line "esistenza"
	para "effimera; per"
	line "farlo, esseri"
	para "passeggeri come"
	line "noi devono amare"
	para "la bellezza del"
	line "presente."

	para "Radicati in questo"
	line "momento, non"
	cont "vacillare!"
	sdone

.battle_won_text
	ctxt "Essere radicati è"
	line "essere in"
	para "equilibrio, ed"
	line "essere in"
	para "equilibrio è"
	line "capire la"
	para "differenza tra la"
	line "furia cieca della"
	para "pura potenza e la"
	line "disciplina per"
	para "resistere a ogni"
	line "avversità."
	done

.after_battle_text
	ctxt "Ti resta un solo"
	line "avversario prima"
	para "di contendere il"
	line "titolo di"
	cont "Campione."

	para "Ti faccio i miei"
	line "auguri."
	sdone

RijonLeagueDaichi_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	dummy_warp $9, $2
	warp_def $1, $5, 3, RIJON_LEAGUE_MURA

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 1
	person_event SPRITE_DAICHI, 2, 5, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, RijonLeagueDaichi_Daichi, -1
