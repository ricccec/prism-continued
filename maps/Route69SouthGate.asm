Route69SouthGate_MapScriptHeader:
 ;trigger count
	db 2

	maptrigger .first_time_speech_trigger
	maptrigger GenericDummyScript

 ;callback count
	db 0

.first_time_speech_trigger
	priorityjump Route69SouthGate_FirstTimeThrough
	end

Route69SouthGateHiddenItem:
	dw EVENT_ROUTE_69_SOUTH_GATE_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route69SouthGateGuard:
	checkevent EVENT_RIVAL_ROUTE_69
	sif true
		jumptextfaceplayer .after_beating_rival_text
	jumptextfaceplayer .before_beating_rival_text

.before_beating_rival_text
	ctxt "Fai attenzione."

	para "A volte Naljo è"
	line "imprevedibile."
	done

.after_beating_rival_text
	ctxt "Continua a lottare"
	line "fino alla fine!"
	done

Route69SouthGate_FirstTimeThrough:
	playmusic MUSIC_MYSTICALMAN_ENCOUNTER
	spriteface 2, DOWN
	showemote EMOTE_SHOCK, 2, 15
	applymovement 2, .guard_walks_to_player
	opentext
	writetext .opening_text
	playwaitsfx SFX_DEX_FANFARE_50_79
	waitbutton
	setflag ENGINE_HAS_MAP
	dotrigger 1
	writetext .after_map_text
	closetext
	applymovement 2, .guard_walks_back
	special RestartMapMusic
	end

.guard_walks_to_player
	step_down
	step_down
	turn_head_left
	step_end

.guard_walks_back
	step_up
	step_up
	turn_head_down
	step_end

.opening_text
	ctxt "Ehi, un momento!"

	para "Non posso farti"
	line "passare, scusa."

	para "C'è un'irruzione"
	line "nella casa qui"
	para "avanti, opera di"
	line "un teppistello."

	para "Ho già chiamato"
	line "qualcuno per"
	para "mandare i"
	line "rinforzi."

	para "<...>"

	para "<...>aspetta. Ti"
	line "manda il Prof. Ilk"
	cont "per aiutare?"

	para "Be', spero sappia"
	line "quel che fa<...>"

	para "<...>senti, da quando"
	line "il crimine è"
	para "aumentato sto qui"
	line "24 ore su 24."

	para "È una bella"
	line "lagna<...>"

	para "Oh, scusa lo"
	line "sfogo."

	para "Comunque, vedo che"
	line "non hai una"
	cont "Cartina."

	para "<...>prendine una:"
	line "non ho voglia di"
	para "compilare denunce"
	line "di scomparsa"
	cont "oggi<...>"

	para "<PLAYER> riceve"
	line "una Cartina!"
	done

.after_map_text
	ctxt "Il trambusto è"
	line "nella casa poco"
	cont "più avanti."

	para "Scommetto che te"
	line "la caverai!"
	sdone

Route69SouthGate_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 4
	warp_def $5, $0, 3, ROUTE_70
	warp_def $4, $9, 1, ROUTE_69_SOUTH
	warp_def $5, $9, 2, ROUTE_69_SOUTH
	warp_def $4, $0, 1, ROUTE_70

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 1, 7, SIGNPOST_ITEM, Route69SouthGateHiddenItem

	;people-events
	db 1
	person_event SPRITE_OFFICER, 3, 1, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, Route69SouthGateGuard, -1
