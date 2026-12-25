FirelightPalletPathB1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

FirelightPalletPathB1FNobu:
	faceplayer
	opentext
	checkevent EVENT_NOBUS_AGGRON_IN_PARTY
	sif false
		jumptext .intro_text
	writetext .found_aggron_text
	special SpecialReturnNobusAggron
	anonjumptable
	dw .not_aggron
	dw .not_aggron
	dw .gave_back_aggron
	dw .only_mon

.intro_text
	ctxt "Ti prego, mi"
	line "aiuti?"

	para "<...>ugh."

	para "Non riesco a"
	line "muovermi<...>"

	para "Il mio amico ha un"
	line "corpo robusto,"
	cont "fatto d'acciaio."

	para "Lui potrebbe"
	line "portarmi a casa."

	para "Ti prego, puoi"
	line "condurlo qui?"

	para "Ora è a casa"
	line "nostra sul"
	para "Percorso 80,"
	line "starà riposando."

	para "Fai presto!"
	done

.found_aggron_text
	ctxt "Hai trovato il mio"
	line "amico?"

	para "<...>"

	para "Grazie al cielo!"
	sdone

.not_aggron
	jumptext .not_aggron_text

.not_aggron_text
	ctxt "Non è saggio"
	line "burlarsi di un"
	cont "vecchio."
	done

.only_mon
	jumptext .only_mon_text

.only_mon_text
	ctxt "Anche se sto"
	line "soffrendo, so che"
	para "stare in questa"
	line "grotta senza"
	para "#mon è"
	line "pericoloso."

	para "Porta con te altri"
	line "#mon e poi"
	cont "torna qui."
	done

.gave_back_aggron
	closetext
	appear 3
	cry AGGRON
	showtext .give_back_aggron_text
	applymovement PLAYER, .player_move_away
	applymovement 3, .aggron_approaches
	follow 3, 2
	applymovement 3, .aggron_nobu_leave
	stopfollow
	disappear 3	; Also clears AGGRON_IN_FIRELIGHT
	disappear 2
	playsound SFX_EXIT_BUILDING
	clearevent EVENT_NOBUS_AGGRON_IN_PARTY
	setevent EVENT_NOBU_IN_HOUSE
	waitsfx
	end

.player_move_away
	step_down
	step_right
	step_end

.aggron_approaches
	step_left
	step_end

.aggron_nobu_leave
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

.give_back_aggron_text
	ctxt "Grazie: ora il mio"
	line "amico mi riporterà"
	cont "a casa."

	para "Ma ho ancora"
	line "bisogno di te."

	para "In fondo a questo"
	line "tunnel riposa un"
	para "potente guardiano"
	line "di Naljo."

	para "Dei folli in abiti"
	line "tradizionali di"
	para "Naljo stanno"
	line "cercando di"
	cont "risvegliarlo!"

	para "Vogliono destare i"
	line "Guardiani di Naljo"
	para "per riportare la"
	line "regione a com'era"
	para "centinaia di anni"
	line "fa."

	para "Non sanno che i"
	line "Guardiani"
	para "uccideranno"
	line "chiunque a Naljo"
	para "non discenda dalla"
	line "prima generazione"
	cont "di Naljo."

	para "Se si sveglia,"
	line "periranno persone"
	para "e #mon"
	line "innocenti!"

	para "Ti prego, fermali"
	line "a ogni costo!"
	sdone

FirelightPalletPathB1F_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $21, $25, 1, FIRELIGHT_ROOMS
	warp_def $9, $7, 3, FIRELIGHT_PALLETPATH_1F

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 5
	person_event SPRITE_SAGE, 23, 36, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 1, FirelightPalletPathB1FNobu, EVENT_RESCUED_NOBU
	person_event SPRITE_AGGRON, 24, 37, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_AGGRON_IN_FIRELIGHT
	person_event SPRITE_POKE_BALL, 5, 23, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PP_UP, EVENT_FIRELIGHT_PALLETPATH_B1F_ITEM_PP_UP
	person_event SPRITE_POKE_BALL, 17, 37, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_DUST_DEVIL, 0, EVENT_FIRELIGHT_PALLETPATH_B1F_TM_DUST_DEVIL
	person_event SPRITE_BOULDER, 21, 33, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
