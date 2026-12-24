Route55_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .unlock_rijon_second_half

.unlock_rijon_second_half
	setevent EVENT_RIJON_SECOND_PART
	return

Route55HiddenItem:
	dw EVENT_ROUTE_55_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route55DirectionsSign:
	ctxt "Catena del Boulder"
	next "<UP>  Sottopasso moli"
	next "<UP><LEFT> TorreArcobaleno"
	next "<UP><RIGHT> Monte Boulder"
	next "<DOWN>  Merson City"
	done

Route55TowerSign:
	checkcode VAR_FACING
	loadarray .SignpostPointersArray
	readarrayhalfword 0
	loadsignpost -1

.SignpostPointersArray
	dw .FacingDown
.SignpostPointersArrayEntrySizeEnd:
	dw .FacingUp
	dw .FacingLeft
	dw .FacingRight

.FacingUp ; cannot read sign facing up
.FacingDown
	ctxt "Torre"
	nl   "   Arcobaleno"
	nl   "    <UP>"
	nl   "    <UP>"
	nl   "    <UP>"
	nl   "    <LEFT>@"
.facingLeftEntryPoint
	stxt "<LEFT><LEFT><LEFT><LEFT><LEFT><LEFT> Tu"
	done

.FacingLeft
	stxt "Torre"
	nl   "   Arcobaleno"
	nl   "    <UP>"
	nl   "    <UP>"
	nl   "    <UP>"
	nl   "    <LEFT><LEFT><LEFT><LEFT><LEFT><LEFT><LEFT><LEFT>"
	nl   "           <UP>"
	nl   "          Tu@"
	done

.FacingRight
	ctxt "Torre"
	nl   "   Arcobaleno"
	nl   "    <UP>"
	nl   "    <UP>"
	nl   "    <UP>"
	nl   "    <UP>@"
	start_asm
	ld hl, .facingLeftEntryPoint
	ret

Route55_Trainer_1:
	trainer EVENT_ROUTE_55_TRAINER_1, HIKER, 5, .before_battle_text, Route55_Trainers_1_2_BattleWon_Text

	ctxt "Perché volare coi"
	line "tuoi #mon"
	para "quando puoi"
	line "camminare con"
	cont "loro?"
	done

.before_battle_text
	ctxt "La strada lunga"
	line "rinfresca sempre"
	cont "le idee!"
	done

Route55_Trainer_2:
	trainer EVENT_ROUTE_55_TRAINER_2, HIKER, 6, .before_battle_text, Route55_Trainers_1_2_BattleWon_Text

	ctxt "Forse quei matti a"
	line "nord vogliono una"
	para "Torre isolata da"
	line "tutto."
	done

.before_battle_text
	ctxt "Perché nessuno si"
	line "degna di ripulire"
	cont "questo sentiero?"
	done

Route55_Trainer_3:
	trainer EVENT_ROUTE_55_TRAINER_3, GENTLEMAN, 1, .before_battle_text, .battle_won_text

	ctxt "Quelli lì credono"
	line "che il nostro"
	para "mondo non sia che"
	line "un gioco creato"
	cont "da loro."

	para "Non sopporto gli"
	line "egocentrici<...>"
	done

.before_battle_text
	ctxt "Entra in questo"
	line "edificio a tuo"
	cont "rischio!"
	done

.battle_won_text
	ctxt "Non ascoltare i"
	line "falsi profeti."
	done

Route55_Trainers_1_2_BattleWon_Text:
	ctxt "Che bel"
	line "allenamento!"
	done

Route55_Dev:
	ctxt "Ciao!"

	para "Abbiamo appena"
	line "rilevato questo"
	cont "edificio."

	para "Va ristrutturato:"
	line "pare che gli"
	para "ultimi inquilini"
	line "se ne siano andati"
	cont "di fretta<...>"

	para "Contiamo di aprire"
	line "prestissimo!"
	done

Route55_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 7, 0, 1, SILK_TUNNEL_1F
	warp_def 5, 13, 2, ROUTE_55_GATE_UNDERGROUND
	warp_def 49, 12, 1, MT_BOULDER_B1F

.CoordEvents: db 0

.BGEvents: db 3
	signpost 25, 13, SIGNPOST_READ, Route55TowerSign
	signpost 30, 2, SIGNPOST_ITEM, Route55HiddenItem
	signpost 55, 9, SIGNPOST_LOAD, Route55DirectionsSign

.ObjectEvents: db 4
	person_event SPRITE_FISHER, 53, 3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, Route55_Trainer_1, -1
	person_event SPRITE_FISHER, 49, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, Route55_Trainer_2, -1
	person_event SPRITE_GENTLEMAN, 27, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route55_Trainer_3, -1
	person_event SPRITE_COOLTRAINER_M, 22, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, Route55_Dev, -1
