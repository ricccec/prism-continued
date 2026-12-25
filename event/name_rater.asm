NameRater:
	ld hl, .intro_text
	call PrintText
	call YesNoBox
	jp c, .cancel
	ld hl, .select_mon_text
	call PrintText
	callba SelectMonFromParty
	jr c, .cancel
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .egg
	call GetCurNick
	call CheckIfMonIsYourOT
	jr c, .traded
	ld hl, .offer_name_change_text
	call PrintText
	call YesNoBox
	jr c, .cancel
	ld hl, .ask_new_name_text
	call PrintText
	call NameRaterCopyPartyPokemonToTemp

	assert PARTYMON == 0
	xor a
	ld [wMonType], a
	ld a, [wCurPartySpecies]
	ld [wd265], a
	ld [wCurSpecies], a
	call GetBaseData
	ld b, 0
	ld de, wStringBuffer2
	callba _NamingScreen
	call IsNewNameEmpty
	ld hl, .same_name_text
	jr c, .samename
	call CompareNewToOld
	ld hl, .same_name_text
	jr c, .samename
	ld hl, wPartyMonNicknames
	ld bc, PKMN_NAME_LENGTH
	ld a, [wCurPartyMon]
	rst AddNTimes
	ld e, l
	ld d, h
	ld hl, wStringBuffer2
	ld bc, PKMN_NAME_LENGTH
	rst CopyBytes
	ld hl, .after_renaming_text
.samename
	push hl
	call GetCurNick
	ld hl, .confirm_new_name_text
	call PrintText
	pop hl
.done
	jp PrintText

.egg
	ld hl, .egg_text
	jr .done

.traded
	ld hl, .traded_text
	jr .done

.cancel
	ld hl, .cancel_text
	jr .done

.intro_text
	ctxt "Salve, salve! Sono"
	line "l'Esperto di nomi."

	para "Valuto i nomi"
	line "dei #mon."

	para "Vuoi che valuti"
	line "qualche nome?"
	done

.select_mon_text
	ctxt "Di quale #mon"
	line "devo valutare il"
	cont "soprannome?"
	prompt

.offer_name_change_text
	ctxt "Mmm<...> <STRBF1><...>"
	line "Non è affatto"
	cont "un brutto nome."

	para "Ma che ne dici di"
	line "un soprannome"
	cont "migliore?"

	para "Vuoi che gliene"
	line "dia uno migliore?"
	done

.ask_new_name_text
	ctxt "Bene. Allora che"
	line "nome gli diamo?"
	prompt

.confirm_new_name_text
	ctxt "Bene. Ora questo"
	line "#mon si chiama"
	cont "<STRBF1>."
	prompt

.after_renaming_text
	ctxt "È un nome migliore"
	line "di prima!"

	para "Ottima scelta!"
	done

.same_name_text
	ctxt "Sembra uguale a"
	line "prima,"
	para "ma questo nuovo"
	line "nome è molto"
	cont "meglio!"

	para "Ottima scelta!"
	done

.egg_text
	ctxt "Uau… Ma è solo"
	line "un Uovo."
	done

.traded_text
	ctxt "Mmm<...> <STRBF1>?"
	line "Che gran nome!"
	cont "È perfetto."

	para "Tratta <STRBF1>"
	line "con tanto amore."
	done

.cancel_text
	ctxt "Va bene. Torna"
	line "quando vuoi."
	done

NameRaterCopyPartyPokemonToTemp:
	push hl
	push de
	push bc
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	ld de, wTempMon
	call CopyNthStruct
	pop bc
	pop de
	pop hl
	ret

CheckIfMonIsYourOT::
; Checks to see if the partymon loaded in [wCurPartyMon] has the different OT as you.  Returns carry if not.
	ld hl, wPartyMonOT
	ld bc, NAME_LENGTH
	ld a, [wCurPartyMon]
	rst AddNTimes
	ld de, wPlayerName
	ld c, NAME_LENGTH
	call StringCmp
	jr nz, .nope

	ld hl, wPartyMon1ID
	ld bc, PARTYMON_STRUCT_LENGTH
	ld a, [wCurPartyMon]
	rst AddNTimes
	ld de, wPlayerID
	ld c, 2 ; number of bytes in which your ID is stored
	call StringCmp
	jr nz, .nope
	ld a, MON_CAUGHTLOCATION
	call GetPartyParam
	rlca
	ld hl, wPlayerGender
	xor [hl]
	and 1
	ret z
.nope
	scf
	ret

IsNewNameEmpty:
; Checks to see if the nickname loaded in wStringBuffer2 is empty.  If so, return carry.
	ld hl, wStringBuffer2
	ld c, PKMN_NAME_LENGTH - 1
.loop
	ld a, [hli]
	cp "@"
	jr z, .terminator
	cp " "
	jr nz, .nonspace
	dec c
	jr nz, .loop

.terminator
	scf
	ret

.nonspace
	and a
	ret

CompareNewToOld:
; Compares the nickname in wStringBuffer2 to the previous nickname.  If they are the same, return carry.
	ld hl, wPartyMonNicknames
	ld bc, PKMN_NAME_LENGTH
	ld a, [wCurPartyMon]
	rst AddNTimes
	push hl
	call GetNicknameLength
	ld b, c
	ld hl, wStringBuffer2
	call GetNicknameLength
	pop hl
	ld a, c
	cp b
	jr nz, .different
	ld de, wStringBuffer2
.loop
	ld a, [de]
	cp "@"
	jr z, .terminator
	cp [hl]
	jr nz, .different
	inc hl
	inc de
	jr .loop

.different
	and a
	ret

.terminator
	scf
	ret

GetNicknameLength:
; Gets the length of the name starting at hl and returns it in c.
	ld c, 0
.loop
	ld a, [hli]
	cp "@"
	ret z
	inc c
	ld a, c
	cp PKMN_NAME_LENGTH - 1
	jr nz, .loop
	ret
