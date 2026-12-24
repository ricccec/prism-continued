MACRO ringdata
	db \1 ; Ring received
	bigdw \2 ; Ash needed
	db \3 ; Level required
	db \4 ; Stone needed
	db \5 ; Stone quantities
	ENDM

JewelingScript::
	opentext
	writetext Jeweling_WelcomeText
	loadscrollingmenudata RingMenu
.jewelingLoop
	scrollingmenu %10
	sif false, then
		closewindow
		jumptext Jewling_WeHopeToSeeYouSoon
	sendif

	addvar -1
	loadarray RingTable
	readarray 3
	comparevartobyte wJewelingLevel
	sif false, then
		readarray 3
		writetext LowLevelText
	selse
		readarrayhalfword 1
		callasmf CheckAsh
		sif =, 2, then
			writetext NotEnoughAshText
		selse
			cmdwitharrayargs
			db takeitem_command, %11, 4, 5
			endcmdwitharrayargs
			sif false, then
				readarray 4
				itemtotext 0, 0
				readarray 5
				itemplural 0
				writetext NotEnoughStonesText
			selse
				readarray 0
				verbosegiveitem ITEM_FROM_MEM, 1
				waitbutton
				sif false, then
					cmdwitharrayargs
					db giveitem_command, %11, 4, 5
					endcmdwitharrayargs
				selse
					readarrayhalfword 1
					callasm TakeAsh
					readarrayhalfword 1
					copybytetovar wScriptArrayCurrentEntry
					divideby 2
					addvar 1
					givecraftingEXP CRAFT_JEWELING
				sendif
			sendif
		sendif
	sendif
	jump .jewelingLoop

Jewling_WeHopeToSeeYouSoon:
	ctxt "Torna presto!"
	done

NotEnoughStonesText:
	ctxt "Per quest'anello"
	line "servono: @"
	deciram hScriptVar, 1, 2
	text ""
	cont "<STRBF1>."
	prompt

LowLevelText:
	ctxt "Devi essere di"
	line "livello @"
	deciram hScriptVar, 1, 2
	ctxt ""
	cont "per quest'anello."
	prompt

NotEnoughAshText:
	ctxt "Servono @"
	deciram hScriptHalfwordVar, 2, 4
	ctxt " g di"
	line "cenere per fare"
	cont "quest'anello."
	prompt

Jeweling_WelcomeText:
	ctxt "Benvenuti!"

	para "Posso farti un"
	line "anello, se hai"

	para "i materiali"
	line "necessari."

	para "Quale anello"
	line "vuoi fare?"
	sdone

RingMenu:
	db %1000010
	db 02, 01
	db 10, 15
	dw .MenuData2
	db 1

.MenuData2
	db %100000
	db 4, SCREEN_WIDTH + 5
	db RingTableEntrySizeEnd - RingTable
	dba RingTable_WithListQuantity
	dba PlaceMenuItemName
	dba PlaceMenuItemRingCost
	dba UpdateItemDescription

PlaceMenuItemRingCost:
	push de
	callba ScrollingMenu_GetDrawnItemAddress
	inc hl
	ld a, [hli]
	ld b, [hl]
	ld c, a
	ld hl, sp + 0
	ld d, h
	ld e, l
	pop hl
	push bc
	lb bc, 2, 4
	call PrintNum
	pop bc
	ld a, " "
	ld [hli], a
	ld a, "g"
	ld [hli], a
	ld [hl], "."
	ret

RingTable_WithListQuantity:
	db 8
RingTable:
	ringdata GRASS_RING, 25, 0, LEAF_STONE, 1
RingTableEntrySizeEnd:
	ringdata FIRE_RING, 25, 4, FIRE_STONE, 1
	ringdata WATER_RING, 50, 8, WATER_STONE, 1
	ringdata THUNDER_RING, 50, 12, THUNDERSTONE, 2
	ringdata SHINY_RING, 75, 17, SHINY_STONE, 3
	ringdata DAWN_RING, 75, 21, DAWN_STONE, 3
	ringdata DUSK_RING, 100, 25, DUSK_STONE, 3
	ringdata MOON_RING, 100, 29, MOON_STONE, 3
RingTableEnd:
	db $ff
