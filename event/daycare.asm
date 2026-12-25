	const_def
	const DAYCARETEXT_CHICK_INTRO
	const DAYCARETEXT_CHICK_EGG
	const DAYCARETEXT_DUDE_INTRO
	const DAYCARETEXT_DUDE_EGG
	const DAYCARETEXT_WHICH_ONE
	const DAYCARETEXT_DEPOSIT
	const DAYCARETEXT_CANT_BREED_EGG
	const DAYCARETEXT_LAST_MON
	const DAYCARETEXT_LAST_ALIVE_MON
	const DAYCARETEXT_COME_BACK_LATER
	const DAYCARETEXT_CANT_ACCEPT_THIS
	const DAYCARETEXT_GENIUSES
	const DAYCARETEXT_ASK_WITHDRAW
	const DAYCARETEXT_WITHDRAW
	const DAYCARETEXT_GOT_BACK_MON
	const DAYCARETEXT_TOO_SOON
	const DAYCARETEXT_PARTY_FULL
	const DAYCARETEXT_NOT_ENOUGH_MONEY
	const DAYCARETEXT_OH_FINE
	const DAYCARETEXT_COME_AGAIN
	const DAYCARETEXT_CHICK_EGG_EXISTS
	const DAYCARETEXT_DUDE_EGG_EXISTS

Special_DayCareMan:
	ld a, DAYCARETEXT_CHICK_EGG_EXISTS
	call TryPrintingEggExistsMessage
	ret nz
	ld hl, wDaycareMan
	bit 0, [hl]
	jr nz, .AskWithdrawMon
	ld a, DAYCARETEXT_CHICK_INTRO
	call DayCareCoupleIntroText
	jr c, .cancel
	call DayCareAskDepositPokemon
	jr c, .print_text
	callba DepositMonWithDaycareMan
	ld hl, wDaycareMan
	set 0, [hl]
	call DayCare_DepositPokemonText
	jp DayCare_InitBreeding

.AskWithdrawMon
	callba GetBreedMon1LevelGrowth
	ld hl, wBreedMon1Nick
	call GetPriceToRetrieveBreedmon
	call DayCare_AskWithdrawBreedMon
	jr c, .print_text
	callba RetrievePokemonFromDaycareMan
	call DayCare_TakeMoney_PlayCry
	ld hl, wDaycareMan
	res 0, [hl]
	res 5, [hl]
	jr .cancel

.print_text
	call PrintDayCareText

.cancel
	ld a, DAYCARETEXT_COME_AGAIN
	jp PrintDayCareText

Special_DayCareLady:
	ld a, DAYCARETEXT_DUDE_EGG_EXISTS
	call TryPrintingEggExistsMessage
	ret nz
	ld hl, wDaycareLady
	bit 0, [hl]
	jr nz, .AskWithdrawMon
	ld a, DAYCARETEXT_DUDE_INTRO
	call DayCareCoupleIntroText
	jr c, .cancel
	call DayCareAskDepositPokemon
	jr c, .print_text
	callba DepositMonWithDaycareLady
	ld hl, wDaycareLady
	set 0, [hl]
	call DayCare_DepositPokemonText
	jp DayCare_InitBreeding

.AskWithdrawMon
	callba GetBreedMon2LevelGrowth
	ld hl, wBreedMon2Nick
	call GetPriceToRetrieveBreedmon
	call DayCare_AskWithdrawBreedMon
	jr c, .print_text
	callba RetrievePokemonFromDaycareLady
	call DayCare_TakeMoney_PlayCry
	ld hl, wDaycareLady
	res 0, [hl]
	ld hl, wDaycareMan
	res 5, [hl]
	jr .cancel

.print_text
	call PrintDayCareText

.cancel
	ld a, DAYCARETEXT_COME_AGAIN
	jp PrintDayCareText

DayCareCoupleIntroText:
	bit 7, [hl]
	jr nz, .okay
	inc a
	set 7, [hl]
.okay
	call PrintDayCareText
	jp YesNoBox

TryPrintingEggExistsMessage:
	ld hl, wDaycareMan
	bit 6, [hl]
	ret z
	call PrintDayCareText
	ld a, 1
	and a
	ret

DayCareAskDepositPokemon:
	ld a, [wPartyCount]
	cp 2
	jr c, .OnlyOneMon
	ld a, DAYCARETEXT_WHICH_ONE
	call PrintDayCareText
	ld b, 6
	callba SelectTradeOrDaycareMon
	jr c, .Declined
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .Egg
	callba CheckForSpecialGiftMon
	jr c, .specialGiftMon
	callba CheckIfOnlyAliveMonIsCurPartyMon
	jr c, .OutOfUsableMons
	ld hl, wPartyMonNicknames
	ld a, [wCurPartyMon]
	call GetNick
	and a
	ret

.Declined
	ld a, DAYCARETEXT_OH_FINE
	scf
	ret

.Egg
	ld a, DAYCARETEXT_CANT_BREED_EGG
	scf
	ret

.OnlyOneMon
	ld a, DAYCARETEXT_LAST_MON
	scf
	ret

.OutOfUsableMons
	ld a, DAYCARETEXT_LAST_ALIVE_MON
	scf
	ret

.specialGiftMon
	ld a, DAYCARETEXT_CANT_ACCEPT_THIS
	scf
	ret

DayCare_DepositPokemonText:
	ld a, DAYCARETEXT_DEPOSIT
	call PrintDayCareText
	ld a, [wCurPartySpecies]
	call PlayCry
	ld a, DAYCARETEXT_COME_BACK_LATER
	jp PrintDayCareText

DayCare_AskWithdrawBreedMon:
	ld a, [wStringBuffer2 + 1]
	and a
	jr nz, .grew_at_least_one_level
	ld a, DAYCARETEXT_TOO_SOON
	call PrintDayCareText
	call YesNoBox
	jr c, .refused
	jr .check_money

.grew_at_least_one_level
	ld a, DAYCARETEXT_GENIUSES
	call PrintDayCareText
	call YesNoBox
	jr c, .refused
	ld a, DAYCARETEXT_ASK_WITHDRAW
	call PrintDayCareText
	call YesNoBox
	jr c, .refused

.check_money
	ld de, wMoney
	ld bc, wStringBuffer2 + 2
	callba CompareMoney
	jr c, .not_enough_money
	ld a, [wPartyCount]
	cp PARTY_LENGTH
	jr nc, .PartyFull
	and a
	ret

.refused
	ld a, DAYCARETEXT_OH_FINE
	scf
	ret

.not_enough_money
	ld a, DAYCARETEXT_NOT_ENOUGH_MONEY
	scf
	ret

.PartyFull
	ld a, DAYCARETEXT_PARTY_FULL
	scf
	ret

DayCare_TakeMoney_PlayCry:
	ld bc, wStringBuffer2 + 2
	ld de, wMoney
	callba TakeMoney
	ld a, DAYCARETEXT_WITHDRAW
	call PrintDayCareText
	ld a, [wCurPartySpecies]
	call PlayCry
	ld a, DAYCARETEXT_GOT_BACK_MON
	jp PrintDayCareText

GetPriceToRetrieveBreedmon:
	ld a, b
	ld [wStringBuffer2], a
	ld a, d
	ld [wStringBuffer2 + 1], a
	ld de, wStringBuffer1
	ld bc, NAME_LENGTH
	rst CopyBytes
	ld hl, 0
	ld bc, 100
	ld a, [wStringBuffer2 + 1]
	rst AddNTimes
	ld de, 100
	add hl, de
	xor a
	ld [wStringBuffer2 + 2], a
	ld a, h
	ld [wStringBuffer2 + 3], a
	ld a, l
	ld [wStringBuffer2 + 4], a
	ret

PrintDayCareText:
	ld e, a
	ld d, 0
	ld hl, .TextTable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp PrintText

.TextTable
	dw .DayCareChickIntro ; DAYCARETEXT_CHICK_INTRO
	dw .DayCareChickExplainEggs ; DAYCARETEXT_CHICK_EGG
	dw .DayCareDudeIntro ; DAYCARETEXT_DUDE_INTRO
	dw .DayCareDudeExplainEggs ; DAYCARETEXT_DUDE_EGG
	dw .WhichOne ; DAYCARETEXT_WHICH_ONE
	dw .Deposited ; DAYCARETEXT_DEPOSIT
	dw .CantAcceptEgg ; DAYCARETEXT_CANT_BREED_EGG
	dw .JustOneMon ; DAYCARETEXT_LAST_MON
	dw .LastHealthyMon ; DAYCARETEXT_LAST_ALIVE_MON
	dw .ComeBackForItLater ; DAYCARETEXT_COME_BACK_LATER
	dw .CantAcceptThis ; DAYCARETEXT_CANT_ACCEPT_THIS
	dw .AreWeGeniusesOrWhat ; DAYCARETEXT_GENIUSES
	dw .AskRetrieveMon ; DAYCARETEXT_ASK_WITHDRAW
	dw .PerfectHeresYourMon ; DAYCARETEXT_WITHDRAW
	dw .GotBackMon ; DAYCARETEXT_GOT_BACK_MON
	dw .ImmediatelyWithdrawMon ; DAYCARETEXT_TOO_SOON
	dw .PartyFull ; DAYCARETEXT_PARTY_FULL
	dw .NotEnoughMoney ; DAYCARETEXT_NOT_ENOUGH_MONEY
	dw .OhFineThen ; DAYCARETEXT_OH_FINE
	dw .ComeAgain ; DAYCARETEXT_COME_AGAIN
	dw .DayCareChickFoundEgg ; DAYCARETEXT_CHICK_EGG_EXISTS
	dw .DayCareDudeFoundEgg ; DAYCARETEXT_DUDE_EGG_EXISTS

.DayCareChickIntro
	ctxt "Come butta?"

	para "Sono la mitica"
	line "tipa della"
	cont "Pensione!"

	para "Vuoi che allevi un"
	line "#mon per te?"
	done

.DayCareChickExplainEggs
	ctxt "Come butta?"

	para "Sono la mitica"
	line "tipa della"
	cont "Pensione!"

	para "Lo sapevi?"

	para "A volte, se lasci"
	line "due #mon"
	para "insieme, compare"
	line "un Uovo!"

	para "Affascinante, eh?"

	para "Allora, vuoi che"
	line "allevi uno dei"
	cont "tuoi #mon?"
	done

.DayCareDudeIntro
	ctxt "Ehi, bello."

	para "Sono io, il tizio"
	line "della Pensione."

	para "Mi fai allevare"
	line "un #mon per te?"
	done

.DayCareDudeExplainEggs
	ctxt "Sono io, il tizio"
	line "della Pensione!"

	para "Lo sai che, se due"
	line "#mon restano"
	para "da soli, compare"
	line "un Uovo?"

	para "La natura fa"
	line "miracoli!"

	para "Vuoi che ti allevi"
	line "un #mon?"
	done

.WhichOne
	ctxt "Quale devo"
	line "allevare per te?"
	prompt

.JustOneMon
	ctxt "Oh? Ma hai un solo"
	line "#mon."
	prompt

.CantAcceptEgg
	ctxt "Mi spiace, non"
	line "accetto Uova."
	prompt

.CantAcceptThis
	ctxt "Mi spiace, non"
	line "posso accettare"
	cont "questo #mon."
	prompt

.LastHealthyMon
	ctxt "Se lo lasci a me,"
	line "poi con cosa"
	cont "lotti?"
	prompt

.Deposited
	ctxt "OK. Mi occuperò"
	line "io del tuo"
	cont "<STRBF1>!"
	prompt

.ComeBackForItLater
	ctxt "Torna a prenderlo"
	line "più tardi."
	done

.AreWeGeniusesOrWhat
	ctxt "Siamo o non siamo"
	line "dei geni?"

	para "Vuoi vedere"
	line "<STRBF1>?"
	done

.AskRetrieveMon
	ctxt "Il tuo <STRBF1>"
	line "è cresciuto molto."

	para "Di livello è"
	line "salito di @"
	deciram wStringBuffer2 + 1, 1, 3
	ctxt "."

	para "Se rivuoi il tuo"
	line "#mon, ti"
	cont "costerà ¥@"
	deciram wStringBuffer2 + 2, 3, 4
	ctxt "."
	done

.PerfectHeresYourMon
	ctxt "Perfetto! Ecco il"
	line "tuo #mon."
	prompt

.GotBackMon
	ctxt "<PLAYER> riprende"
	line "<STRBF1>."
	prompt

.ImmediatelyWithdrawMon
	ctxt "Eh? Di già?"
	line "Il tuo <STRBF1>"
	para "ha bisogno di più"
	line "tempo con noi."

	para "Se rivuoi il tuo"
	line "#mon, ti"
	cont "costerà ¥100."
	done

.PartyFull
	ctxt "Non hai spazio"
	line "in squadra."
	prompt

.NotEnoughMoney
	ctxt "Non hai"
	line "abbastanza soldi."
	prompt

.OhFineThen
	ctxt "Ah, va bene."
	prompt

.ComeAgain
	ctxt "Torna a trovarci."
	done

.DayCareChickFoundEgg
	ctxt "Ehi, indovina cosa"
	line "abbiamo trovato"
	cont "in giardino!"

	para "Proprio così:"

	para "un Uovo!"

	para "Vai fuori a vedere"
	line "coi tuoi occhi!"
	done

.DayCareDudeFoundEgg
	ctxt "Incredibile!"

	para "Proprio in"
	line "giardino abbiamo"
	cont "trovato un Uovo!"

	para "È spuntato così,"
	line "all'improvviso,"
	cont "dal nulla!"

	para "Vieni a vedere!"
	done

Special_DayCareManOutside:
	ld hl, wDaycareMan
	bit 6, [hl]
	jr nz, .AskGiveEgg
	ld hl, .no_egg_text
	jp PrintText

.AskGiveEgg
	ld hl, .egg_text
	call PrintText
	call YesNoBox
	jr c, .Declined
	ld a, [wPartyCount]
	cp PARTY_LENGTH
	jr nc, .PartyFull
	call DayCare_GiveEgg
	ld hl, wDaycareMan
	res 6, [hl]
	call DayCare_InitBreeding
	ld hl, .GotEggText
	call PrintText
	ld de, SFX_GET_EGG_FROM_DAYCARE_LADY
	call PlaySFX
	ld c, 120
	call DelayFrames
	xor a
	ldh [hScriptVar], a
	ret

.Declined
	ld hl, .prompt_discard_text
	call PrintText
	call YesNoBox
	ld hl, .left_behind_text
	jr c, .PrintAndFail
	ld hl, .discarded_text
	call PrintText
	xor a
	ldh [hScriptVar], a
	ret

.PartyFull
	ld hl, .party_full_text
.PrintAndFail
	call PrintText
	ld a, 1
	ldh [hScriptVar], a
	ret

.no_egg_text
	ctxt "Non ancora<...>"
	done

.egg_text
	ctxt "Wow, un Uovo!"

	para "Vuoi prenderlo?"
	done

.GotEggText
	ctxt "<PLAYER> riceve"
	line "l'Uovo!"
	done

.discarded_text
	ctxt "L'Uovo è stato"
	line "lasciato alla"
	cont "coppia della"
	cont "Pensione."
	done

.party_full_text
	ctxt "Non hai spazio"
	line "in squadra."
	cont "Torna più tardi."
	done

.prompt_discard_text
	ctxt "Vuoi lasciare"
	line "l'Uovo alla"
	para "coppia della"
	line "Pensione?"
	done

.left_behind_text
	ctxt "L'Uovo è rimasto"
	line "in giardino."
	done

DayCare_GiveEgg:
	ld a, [wEggMonLevel]
	ld [wCurPartyLevel], a
	ld hl, wPartyCount
	ld a, [hl]
	cp PARTY_LENGTH
	jr nc, .PartyFull
	inc a
	ld [hl], a

	ld c, a
	ld b, 0
	add hl, bc
	ld a, EGG
	ld [hli], a
	ld a, [wEggMonSpecies]
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	ld a, -1
	ld [hl], a

	ld hl, wPartyMonNicknames
	ld bc, PKMN_NAME_LENGTH
	call DayCare_GetCurrentPartyMember
	ld hl, wEggNick
	rst CopyBytes

	ld hl, wPartyMonOT
	ld bc, NAME_LENGTH
	call DayCare_GetCurrentPartyMember
	ld hl, wEggOT
	rst CopyBytes

	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	call DayCare_GetCurrentPartyMember
	ld hl, wEggMon
	ld bc, wEggMonEnd - wEggMon
	rst CopyBytes

	call GetBaseData
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ld b, h
	ld c, l
	ld hl, MON_ID + 1
	add hl, bc
	push hl
	ld hl, MON_MAXHP
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	push bc
	ld b, 0
	predef CalcPkmnStats
	pop bc
	ld hl, MON_HP
	add hl, bc
	xor a
	ld [hli], a
	ld [hl], a
	and a
	ret

.PartyFull
	scf
	ret

DayCare_GetCurrentPartyMember:
	ld a, [wPartyCount]
	dec a
	rst AddNTimes
	ld d, h
	ld e, l
	ret

DayCare_InitBreeding:
	ld a, [wDaycareLady]
	bit 0, a
	ret z
	ld a, [wDaycareMan]
	bit 0, a
	ret z
	callba CheckBreedmonCompatibility
	and a
	ret z
	inc a
	ret z
	ld hl, wDaycareMan
	set 5, [hl]
.loop
	call Random
	cp 150
	jr c, .loop
	ld [wStepsToEgg], a

	xor a
	ld hl, wEggMon
	ld bc, wEggMonEnd - wEggMon
	call ByteFill
	ld hl, wEggNick
	ld bc, PKMN_NAME_LENGTH
	call ByteFill
	ld hl, wEggOT
	ld bc, NAME_LENGTH
	call ByteFill
	ld a, [wBreedMon1DVs]
	ld [wTempMonDVs], a
	ld a, [wBreedMon1DVs + 1]
	ld [wTempMonDVs + 1], a
	ld a, [wBreedMon1Species]
	ld [wCurPartySpecies], a
	ld a, 3
	ld [wMonType], a
	ld a, [wBreedMon1Species]
	cp DITTO
	ld a, 1
	jr z, .LoadWhichBreedmonIsTheMother
	ld a, [wBreedMon2Species]
	cp DITTO
	ld a, 0
	jr z, .LoadWhichBreedmonIsTheMother
	callba GetGender
	ld a, 0
	jr z, .LoadWhichBreedmonIsTheMother
	inc a

.LoadWhichBreedmonIsTheMother
	ld [wBreedMotherOrNonDitto], a
	and a
	ld a, [wBreedMon1Species]
	jr z, .GotMother
	ld a, [wBreedMon2Species]

.GotMother
	ld [wCurPartySpecies], a
	callba GetEggSpecies
	ld a, EGG_LEVEL
	ld [wCurPartyLevel], a

; Illumise and Volbeat can have eggs of either species
	ld a, [wCurPartySpecies]
	cp ILLUMISE
	jr z, .illumise_or_volbeat
	cp VOLBEAT
	jr nz, .got_species
.illumise_or_volbeat
	call Random
	add a, a
	; a = carry ? VOLBEAT : ILLUMISE
	assert VOLBEAT == ILLUMISE - 1
	sbc a
	add ILLUMISE
.got_species
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	ld [wEggMonSpecies], a

	call GetBaseData
	ld hl, wEggNick
	ld de, .String_EGG
	call CopyName2
	ld hl, wPlayerName
	ld de, wEggOT
	ld bc, NAME_LENGTH
	rst CopyBytes
	xor a
	ld [wEggMonItem], a
	ld de, wEggMonMoves
	xor a
	ld [wFillMoves_IsPartyMon], a
	predef FillMoves
	callba InitEggMoves
	ld hl, wEggMonID
	ld a, [wPlayerID]
	ld [hli], a
	ld a, [wPlayerID + 1]
	ld [hl], a
	ld a, [wCurPartyLevel]
	ld d, a
	callba CalcExpAtLevel
	ld hl, wEggMonExp
	ldh a, [hMultiplicand]
	ld [hli], a
	ldh a, [hMultiplicand + 1]
	ld [hli], a
	ldh a, [hMultiplicand + 2]
	ld [hl], a
	xor a
	ld b, wEggMonDVs - wEggMonStatExp
	ld hl, wEggMonStatExp
.loop2
	ld [hli], a
	dec b
	jr nz, .loop2
	ld hl, wEggMonDVs
	call Random
	ld [hli], a
	ld [wTempMonDVs], a
	call Random
	ld [hld], a
	ld [wTempMonDVs + 1], a
	ld de, wBreedMon1DVs
	ld a, [wBreedMon1Species]
	cp DITTO
	jr z, .GotDVs
	ld de, wBreedMon2DVs
	ld a, [wBreedMon2Species]
	cp DITTO
	jr z, .GotDVs
	ld a, BREEDMON
	ld [wMonType], a
	push hl
	callba GetGender
	pop hl
	ld de, wBreedMon1DVs
	ld bc, wBreedMon2DVs
	jr c, .SkipDVs
	jr z, .ParentCheck2
	ld a, [wBreedMotherOrNonDitto]
	and a
	jr z, .GotDVs
	ld d, b
	ld e, c
	jr .GotDVs

.ParentCheck2
	ld a, [wBreedMotherOrNonDitto]
	and a
	jr nz, .GotDVs
	ld d, b
	ld e, c

.GotDVs
	ld a, [de]
	inc de
	and $f
	ld b, a
	ld a, [hl]
	and $f0
	add b
	ld [hli], a
	ld a, [de]
	and 7
	ld b, a
	ld a, [hl]
	and $f8
	add b
	ld [hl], a

.SkipDVs
	ld hl, wStringBuffer1
	ld de, wMonOrItemNameBuffer
	ld bc, NAME_LENGTH
	rst CopyBytes
	ld hl, wEggMonMoves
	ld de, wEggMonPP
	predef FillPP
	ld hl, wMonOrItemNameBuffer
	ld de, wStringBuffer1
	ld bc, NAME_LENGTH
	rst CopyBytes
	ld a, [wBaseEggSteps]
	ld hl, wEggMonHappiness
	ld [hli], a
	xor a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, [wCurPartyLevel]
	ld [wEggMonLevel], a
	ret

.String_EGG
	db "Uovo@"
