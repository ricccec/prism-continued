ClathriteB1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

ClathriteB1FTrap:
	checkitem FLUFFY_COAT
	sif true
		end
	showtext .text
	applymovement PLAYER, .movement
	end

.text
	ctxt "Brr, qui dentro fa"
	line "troppo freddo."

	para "Se non voglio"
	line "l'ipotermia, per"
	para "ora meglio"
	line "tornare indietro."
	sdone

.movement
	step_right
	step_end

ClathriteB1F_Trainer_1:
	trainer EVENT_CLATHRITE_B1F_TRAINER_1, BOARDER, 1, .before_battle_text, .defeated_text

	ctxt "Almeno scivolare"
	line "qui con la tavola"
	cont "è divertente."
	done

.before_battle_text:
	ctxt "Mi sono perso, mi"
	line "aiuti a uscire?"
	done

.defeated_text:
	ctxt "Direi di no."
	done

ClathriteB1F_Trainer_2:
	trainer EVENT_CLATHRITE_B1F_TRAINER_2, BOARDER, 2, .before_battle_text, .defeated_text

	ctxt "Dicono che in"
	line "questa grotta viva"
	cont "un leggendario<...>"

	para "Beh, sarà solo"
	line "una diceria."
	done

.before_battle_text:
	ctxt "Sono appena"
	line "entrato: cerco"
	para "#mon di"
	line "Ghiaccio da"
	cont "catturare!"
	done

.defeated_text:
	ctxt "Capisci perché mi"
	line "servirebbero."
	done

ClathriteB1F_MapEventHeader:: db 0, 0

.Warps
	db 4
	warp_def $21, $f, 1, CLATHRITE_B2F
	warp_def $29, $1d, 3, CLATHRITE_1F
	warp_def $3, $3, 3, CLATHRITE_B2F
	warp_def $17, $1b, 2, CLATHRITE_1F

.CoordEvents
	db 2
	xy_trigger 0, $18, $19, ClathriteB1FTrap
	xy_trigger 0, $27, $1a, ClathriteB1FTrap

.BGEvents
	db 0

.ObjectEvents
	db 4
	person_event SPRITE_POKE_BALL, 16, 18, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, ETHER, EVENT_CLATHRITE_B1F_ITEM_ETHER
	person_event SPRITE_POKE_BALL, 22, 2, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PP_UP, EVENT_CLATHRITE_B1F_ITEM_PP_UP
	person_event SPRITE_BOARDER, 6, 20, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, ClathriteB1F_Trainer_1, -1
	person_event SPRITE_BOARDER, 22, 26, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, ClathriteB1F_Trainer_2, -1
