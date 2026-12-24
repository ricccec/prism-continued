HappinessRater_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HappinessRater_GoldToken:
	dw EVENT_HAPPINESS_RATER_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

HappinessRaterNPC:
	faceplayer
	opentext
	special GetFirstPokemonHappiness
	writetext .rating_text
	divideby 50
	anonjumptable
	dw .low_tier
	dw .D_tier
	dw .C_tier
	dw .B_tier
	dw .A_tier
	dw .S_tier

.S_tier
	writetext .S_tier_text
	checkevent EVENT_GOT_TM27
	sif false, then
		writetext .give_return_text
		givetm TM_RETURN + RECEIVED_TM
		setevent EVENT_GOT_TM27
	sendif
	closetextend

.A_tier
	jumptext .A_tier_text

.B_tier
	jumptext .B_tier_text

.C_tier
	jumptext .C_tier_text

.D_tier
	jumptext .D_tier_text

.low_tier
	checkevent EVENT_GOT_TM21
	sif false, then
		writetext .give_frustration_text
		givetm TM_FRUSTRATION + RECEIVED_TM
		setevent EVENT_GOT_TM21
	sendif
	closetextend

.rating_text
	ctxt "Ciao, sono la"
	line "Giudice Felicità."

	para "So valutare in un"
	line "attimo la"
	para "felicità dei"
	line "tuoi #mon!"

	para "Mi mostri il tuo"
	line "<STRBF3> per un"
	cont "momento, per"
	cont "favore?"

	para "Hmm<...>"

	para "Il tuo <STRBF3>"
	line "ottiene @"
	deciram hScriptVar, 1, 0
	text "/255."
	prompt

.S_tier_text
	ctxt "Voto: S!"

	para "Questo #mon"
	line "ti adora alla"
	cont "follia!"
	sdone

.A_tier_text
	ctxt "Voto: A"

	para "Il tuo #mon"
	line "ti vuole un gran"
	cont "bene!"
	done

.B_tier_text
	ctxt "Voto: B"

	para "Questo #mon"
	line "sembra felice."
	done

.C_tier_text
	ctxt "Voto: C"

	para "Al tuo #mon"
	line "di te non"
	cont "importa granché."
	done

.D_tier_text
	ctxt "Voto: D"

	para "Pare che il tuo"
	line "#mon non si sia"
	cont "ancora abituato"
	cont "a te."
	done

.give_return_text
	ctxt "Prendi pure"
	line "questa MT, te la"
	cont "meriti!"
	sdone

.give_frustration_text
	ctxt "Se ti do questa"
	line "MT, te ne vai da"
	cont "qui?"
	sdone

HappinessRater_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $5, $2, 3, OXALIS_CITY
	warp_def $5, $3, 3, OXALIS_CITY

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 4, 0, SIGNPOST_ITEM, HappinessRater_GoldToken

.ObjectEvents
	db 1
	person_event SPRITE_TEACHER, 1, 2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, HappinessRaterNPC, -1
