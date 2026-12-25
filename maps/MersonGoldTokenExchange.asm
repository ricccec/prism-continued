MersonGoldTokenExchange_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MersonGoldTokenExchangeNPC:
	faceplayer
	opentext
	checkevent EVENT_GOLDTOKENMAN_INTRO
	sif false, then
		writetext MersonGoldTokenExchange_Text_Intro
		setevent EVENT_GOLDTOKENMAN_INTRO
	sendif
	scriptstartasm
	ld hl, MersonGoldTokenExchange_EventFlags
	call CountEventFlagsFromList
	ld a, e
	cp 8
	ld hl, MersonGoldTokenExchange_CheckFinishedDex
	ret z
	ld hl, MersonGoldTokenExchange_AfterFillingDex
	ret nc
	ldh [hScriptVar], a
	ld hl, wPokedexCaught
	ld b, wEndPokedexCaught - wPokedexCaught
	call CountSetBits
	push af
	ldh a, [hScriptVar]
	inc a
	ld b, a
	swap a
	sub b
	add a, a
	ld b, a
	pop af
	cp b
	ld hl, MersonGoldTokenExchange_RequirementsForMilestone
	ret c
	scriptstopasm
	writetext MersonGoldTokenExchange_Text_PassedMilestone
	waitbutton
	verbosegiveitem GOLD_TOKEN, 4
	sif false
		jumptext MersonGoldTokenExchange_Text_NeedMoreSpace
	closetext
	scriptstartasm
	ld hl, MersonGoldTokenExchange_EventFlags
.loop
	ld a, [hli]
	ld d, [hl]
	ld e, a
	inc hl
	push hl
	push de
	ld b, CHECK_FLAG
	predef EventFlagAction
	pop de
	pop hl
	jr nz, .loop
	ld b, 1
	predef EventFlagAction
	ld hl, 0
	ret

MersonGoldTokenExchange_EventFlags:
	dw EVENT_GOLDTOKENMAN_MILESTONE_1
	dw EVENT_GOLDTOKENMAN_MILESTONE_2
	dw EVENT_GOLDTOKENMAN_MILESTONE_3
	dw EVENT_GOLDTOKENMAN_MILESTONE_4
	dw EVENT_GOLDTOKENMAN_MILESTONE_5
	dw EVENT_GOLDTOKENMAN_MILESTONE_6
	dw EVENT_GOLDTOKENMAN_MILESTONE_7
	dw EVENT_GOLDTOKENMAN_MILESTONE_8
	dw EVENT_GOLDTOKENMAN_MILESTONE_9
	dw -1

MersonGoldTokenExchange_RequirementsForMilestone:
	jumptext MersonGoldTokenExchange_Text_RequirementsForMilestone

MersonGoldTokenExchange_CheckFinishedDex:
	checkcode VAR_DEXCAUGHT
	sif <, 253
		jumptext MersonGoldTokenExchange_Text_RequirementsForSpecialGift
	writetext MersonGoldTokenExchange_Text_FinishedDex
	waitbutton
	verbosegiveitem SHOP_TICKET, 1
	sif false
		jumptext MersonGoldTokenExchange_Text_NeedMoreSpace
	setevent EVENT_GOLDTOKENMAN_MILESTONE_9
	jumptext MersonGoldTokenExchange_Text_TicketGrantsAccessToShop

MersonGoldTokenExchange_AfterFillingDex:
	checkevent EVENT_SILPH_WAREHOUSE_GUARD_MOVED
	sif false
		jumptext MersonGoldTokenExchange_Text_AllICanRememberAboutSecretShop
	checkevent EVENT_TOLD_GOLDTOKENMAN_SECRET_SHOP_LOCATION
	setevent EVENT_TOLD_GOLDTOKENMAN_SECRET_SHOP_LOCATION
	sif false
		jumptext MersonGoldTokenExchange_Text_WhatSecretShopInSilphWarehouse
	jumptext MersonGoldTokenExchange_Text_AfterFillingDex

MersonGoldTokenExchange_Text_Intro:
	ctxt "Salve! Sono un"
	line "gran fan dei"
	cont "#mon!"

	para "Ogni 30 #mon"
	line "che possiedi ti"
	para "darò 4 Gettoni"
	line "d'Oro."

	para "Buon affare, no?"
	sdone

MersonGoldTokenExchange_Text_NeedMoreSpace:
	ctxt "Ti serve più"
	line "spazio per il"
	cont "regalo!"
	done

MersonGoldTokenExchange_Text_PassedMilestone:
	start_asm
	call MersonGoldTextExchange_GetMilestoneNumber
	ld hl, .text
	ret
.text
	ctxt "Hai superato il"
	line "<STRBF1> traguardo!"
	done

MersonGoldTokenExchange_Text_RequirementsForMilestone:
	start_asm
	call MersonGoldTextExchange_GetMilestoneNumber
	ldh a, [hScriptVar]
	inc a
	ld l, a
	swap a
	sub l
	add a, a
	ldh [hTemp], a
	ld hl, .text
	ret
.text
	ctxt "Devi possedere"
	line "@"
	deciram hTemp, 1, 3
	ctxt " #mon per"
	para "superare il"
	line "<STRBF1> traguardo!"
	done

MersonGoldTextExchange_GetMilestoneNumber:
	push bc
	ldh a, [hScriptVar]
	ld hl, MersonGoldTokenExchange_Text_OrdinalNumbers
	call GetNthString
	ld d, h
	ld e, l
	ld hl, wStringBuffer1
	ld bc, 8
	ld a, "@"
	push hl
	call ByteFill
	pop hl
	call PlaceString
	pop bc
	ret

MersonGoldTokenExchange_Text_OrdinalNumbers:
	db "primo@"
	db "secondo@"
	db "terzo@"
	db "quarto@"
	db "quinto@"
	db "sesto@"
	db "settimo@"
	db "ottavo@"

MersonGoldTokenExchange_Text_FinishedDex:
	ctxt "Notevole!"

	para "Hai completato il"
	line "#dex di Naljo!"

	para "Come promesso,"
	line "ecco il mio regalo"
	cont "specialissimo."
	sdone

MersonGoldTokenExchange_Text_TicketGrantsAccessToShop:
	ctxt "Questo biglietto"
	line "ti dà accesso a un"
	para "negozio speciale,"
	line "da qualche parte"
	cont "a Rijon."

	para "Ah, quando lo"
	line "usavo per comprare"
	para "gli oggetti rari"
	line "che vendevano<...>"

	para "Ma ormai non mi"
	line "serve più."

	para "Se solo ricordassi"
	line "dov'era, te lo"
	cont "direi."

	para "Ricordo solo che"
	line "ci arrivavo col"
	para "Magnetotreno da"
	line "Naljo."
	done

MersonGoldTokenExchange_Text_RequirementsForSpecialGift:
	ctxt "Ho un regalo molto"
	line "speciale per chi"
	para "completa il"
	line "#dex di Naljo!"

	para "Torna a trovarmi"
	line "quando l'avrai"
	cont "completato."
	done

MersonGoldTokenExchange_Text_AllICanRememberAboutSecretShop:
	ctxt "Hmm<...> da qualche"
	line "parte vicino al"
	cont "Magnetotreno<...>"

	para "Comunque,"
	line "congratulazioni"
	cont "per l'impresa."

	para "Hai reso molto"
	line "felice un fan dei"
	cont "#mon."
	done

MersonGoldTokenExchange_Text_WhatSecretShopInSilphWarehouse:
	ctxt "Cosa? Il negozio è"
	line "nel Deposito"
	cont "Silph?"

	para "Ah, ora ricordo!"

	para "Goditi la sua"
	line "merce!"
	done

MersonGoldTokenExchange_Text_AfterFillingDex:
	ctxt "Sono ancora"
	line "sbalordito dalla"
	cont "tua impresa."

	para "Hai reso molto"
	line "felice un fan dei"
	cont "#mon."
	done

MersonGoldTokenExchange_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $5, $4, 2, MERSON_CITY
	warp_def $5, $5, 2, MERSON_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_GENTLEMAN, 3, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, 8 + PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, MersonGoldTokenExchangeNPC, -1
