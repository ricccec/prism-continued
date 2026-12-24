HaywardMartF6_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HaywardMartVendingMachine:
	opentext
.loop
	writetext .vending_machine_text
	special PlaceMoneyTopRight
	menuanonjumptable .VendingMachineMenu
	dw .quit
	dw .fresh_water
	dw .soda_pop
	dw .lemonade

.quit
	closetextend

.VendingMachineMenu
	db $40 ; flags
	db 03, 00 ; start coords
	db 10, 13 ; end coords
	dw .MenuData2
	db 1 ; default option

.MenuData2
	db %10000000 ; flags
	db 3
	db "Acqua Fresca@"
	db "Gassosa@"
	db "Lemonsucco@"

.fresh_water
	checkmoney 0, 200
	sif <, 2, then
		giveitem FRESH_WATER, 1
		sif true, then
			takemoney 0, 200
			itemtotext FRESH_WATER, 0
			writebyte 1
		sendif
	sendif
	jump .processed_selection

.soda_pop
	checkmoney 0, 300
	sif <, 2, then
		giveitem SODA_POP, 1
		sif true, then
			takemoney 0, 300
			itemtotext SODA_POP, 0
			writebyte 1
		sendif
	sendif
	jump .processed_selection

.lemonade
	checkmoney 0, 350
	sif <, 2, then
		giveitem LEMONADE, 1
		sif true, then
			takemoney 0, 350
			itemtotext LEMONADE, 0
			writebyte 1
		sendif
	sendif

.processed_selection
	anonjumptable
	dw .no_room
	dw .item_OK
	dw .no_money

.no_money
	writetext .no_money_text
	jump .loop

.no_room
	writetext .no_room_text
	jump .loop

.item_OK
	pause 10
	playsound SFX_ENTER_DOOR
	writetext .got_item_text
	buttonsound
	itemnotify
	waitbutton
	jump .loop

.vending_machine_text
	ctxt "Un distributore!"
	line "Ecco il menù."
	done

.no_money_text
	ctxt "Ops, soldi non"
	line "sufficienti<...>"
	sdone

.no_room_text
	ctxt "Non c'è più"
	line "spazio per la"
	cont "roba<...>"
	sdone

.got_item_text
	ctxt "Clang!"

	para "È uscito:"
	line "<STRBF1>."
	done

HaywardMartF6OrbGirl:
	faceplayer
	opentext
	clearevent EVENT_0
	checkevent EVENT_EXPLAIN_EGGS
	sif false, then
		writetext .introduction_text
		setevent EVENT_EXPLAIN_EGGS
	sendif
	checkitem RUBY_EGG
	sif true, then
		writetext .have_ruby_egg_text
		yesorno
		sif true, then
			setevent EVENT_0
			takeitem RUBY_EGG, 1
			giveitem RED_ORB, 1
			writetext .receive_red_orb_text
			setevent EVENT_GAVE_RUBY_EGG
			playwaitsfx SFX_DEX_FANFARE_200_229
		selse
			writetext .refused_to_give_egg_text
		sendif
	sendif
	checkitem SAPPHIRE_EGG
	sif true, then
		writetext .have_sapphire_egg_text
		yesorno
		sif true, then
			setevent EVENT_0
			takeitem SAPPHIRE_EGG, 1
			giveitem BLUE_ORB, 1
			writetext .receive_blue_orb_text
			setevent EVENT_GAVE_SAPPHIRE_EGG
			playwaitsfx SFX_DEX_FANFARE_200_229
		selse
			writetext .refused_to_give_egg_text
		sendif
	sendif
	checkitem EMERALD_EGG
	sif true, then
		writetext .have_emerald_egg_text
		yesorno
		sif true, then
			setevent EVENT_0
			takeitem EMERALD_EGG, 1
			giveitem GREEN_ORB, 1
			writetext .receive_green_orb_text
			setevent EVENT_GAVE_EMERALD_EGG
			playwaitsfx SFX_DEX_FANFARE_200_229
		selse
			writetext .refused_to_give_egg_text
		sendif
	sendif
	checkevent EVENT_GAVE_RUBY_EGG
	iffalse .didntGetAll
	checkevent EVENT_GAVE_SAPPHIRE_EGG
	iffalse .didntGetAll
	checkevent EVENT_GAVE_EMERALD_EGG
	iffalse .didntGetAll
	jumptext .already_gave_all_eggs_text

.didntGetAll
	checkevent EVENT_0
	sif true
		jumptext .come_back_text
	jumptext .dont_have_eggs_text

.introduction_text
	ctxt "Oh, ciao."

	para "Cerco delle uova"
	line "speciali."

	para "Non uova di"
	line "#mon, ma uova"
	cont "segrete."

	para "Sono difficili da"
	line "trovare."

	para "Se ne trovi una"
	line "che mi serve, ti"
	para "darò una sfera"
	line "lucente avuta"
	para "cinque anni fa da"
	line "un Allenatore."

	para "Quell'Allenatore"
	line "poi diventò il"
	para "Campione di"
	line "Rijon<...>"

	para "<...>ma sparì un"
	line "anno dopo."
	sdone

.have_ruby_egg_text
	ctxt "Hai un lussuoso"
	line "Uovo Rubino!"

	para "Te lo scambio con"
	line "la mia Sfera"
	cont "Rossa!"

	para "Scambiamo?"
	done

.have_sapphire_egg_text
	ctxt "Hai uno splendido"
	line "Uovo Zaffiro!"

	para "Te lo scambio con"
	line "la mia Sfera Blu!"

	para "Scambiamo?"
	done

.have_emerald_egg_text
	ctxt "Hai un brillante"
	line "UovoSmeraldo!"

	para "Te lo scambio con"
	line "la mia Sfera"
	cont "Verde!"

	para "Scambiamo?"
	done

.receive_red_orb_text
	ctxt "Bene, ecco la tua"
	line "Sfera Rossa!"
	sdone

.receive_blue_orb_text
	ctxt "Magnifico, ecco"
	line "la tua Sfera Blu!"
	sdone

.receive_green_orb_text
	ctxt "Ecco la tua Sfera"
	line "Verde!"
	sdone

.refused_to_give_egg_text
	ctxt "Dai, quell'uovo"
	line "non ti serve a"
	cont "niente!"
	sdone

.dont_have_eggs_text
	ctxt "Non hai uova che"
	line "mi interessano."

	para "Torna quando ne"
	line "avrai."
	done

.come_back_text
	ctxt "Torna quando"
	line "avrai altre uova"
	cont "speciali."
	done

.already_gave_all_eggs_text
	ctxt "Come? Ho finito"
	line "le sfere."

	para "Ho già tutte le"
	line "uova che"
	cont "desideravo."
	done

HaywardMartF6NPC:
	ctxt "Quella ragazza"
	line "vuole liberarsi"
	cont "delle sue sfere."

	para "Al posto suo me"
	line "le terrei strette."
	done

HaywardMartF6_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $0, $10, 2, HAYWARD_MART_F5
	warp_def $0, $2, 2, HAYWARD_MART_ELEVATOR

.CoordEvents
	db 0

.BGEvents
	db 4
	signpost 1, 12, SIGNPOST_UP, HaywardMartVendingMachine
	signpost 1, 13, SIGNPOST_UP, HaywardMartVendingMachine
	signpost 1, 14, SIGNPOST_UP, HaywardMartVendingMachine
	signpost 1, 15, SIGNPOST_UP, HaywardMartVendingMachine

.ObjectEvents
	db 2
	person_event SPRITE_LASS, 4, 9, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, HaywardMartF6OrbGirl, -1
	person_event SPRITE_YOUNGSTER, 5, 13, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, PERSONTYPE_TEXTFP, 0, HaywardMartF6NPC, -1
