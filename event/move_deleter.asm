MoveDeletion:
	ld hl, .IntroText
	call PrintText
	call YesNoBox
	jr c, .declined
	ld hl, .AskWhichMonText
	call PrintText
	callba SelectMonFromParty
	jr c, .declined
	ld a, [wCurPartySpecies]
	cp EGG
	ld hl, .EggText
	jr z, .print_text_and_exit
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1Moves + 1
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ld a, [hl]
	and a
	ld hl, .OnlyOneMoveText
	jr z, .print_text_and_exit
	ld hl, .AskWhichMoveText
	call PrintText
	call LoadStandardMenuHeader
	callba ChooseMoveToDelete
	push af
	call ReturnToMapWithSpeechTextbox
	pop af
	jr c, .declined
	ld a, [wMenuCursorY]
	push af
	ld a, [wCurSpecies]
	ld [wd265], a
	call GetMoveName
	ld hl, .ConfirmDeleteText
	call PrintText
	call YesNoBox
	pop bc
	jr c, .declined
	call .DeleteMove
	call WaitSFX
	ld de, SFX_MOVE_DELETED
	call PlayWaitSFX
	ld hl, .MoveDeletedText
	jr .print_text_and_exit

.declined
	ld hl, .DeclinedDeletionText
.print_text_and_exit
	jp PrintText

.OnlyOneMoveText
	ctxt "Quel #mon sa"
	line "una sola mossa."
	done

.ConfirmDeleteText
	ctxt "Faccio scordare"
	line "<STRBF1>?"
	done

.MoveDeletedText
	ctxt "Fatto! Il #mon"
	line "scorda la mossa."
	done

.EggText
	ctxt "Un Uovo non sa"
	line "nessuna mossa!"
	done

.DeclinedDeletionText
	ctxt "No? Allora torna"
	line "a trovarmi."
	done

.AskWhichMoveText
	ctxt "Quale mossa deve"
	line "scordare?"
	prompt

.IntroText
	ctxt "Ehm<...> Ah, sì, sono"
	line "il Dimenticamosse."

	para "Faccio scordare"
	line "le mosse ai"
	cont "#mon."

	para "Ne faccio scordare"
	line "una a un #mon?"
	done

.AskWhichMonText
	ctxt "Quale #mon?"
	prompt

.DeleteMove
	ld a, b
	push bc
	dec a
	ld c, a
	ld b, 0
	ld hl, wPartyMon1Moves
	add hl, bc
	ld a, [wCurPartyMon]
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	pop bc
	push bc
	inc b
.loop
	ld a, b
	cp NUM_MOVES + 1
	jr z, .okay
	inc hl
	ld a, [hld]
	ld [hl], a
	inc hl
	inc b
	jr .loop

.okay
	xor a
	ld [hl], a
	pop bc

	ld a, b
	push bc
	dec a
	ld c, a
	ld b, 0
	ld hl, wPartyMon1PP
	add hl, bc
	ld a, [wCurPartyMon]
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	pop bc
	inc b
.loop2
	ld a, b
	cp NUM_MOVES + 1
	jr z, .done
	inc hl
	ld a, [hld]
	ld [hl], a
	inc hl
	inc b
	jr .loop2

.done
	xor a
	ld [hl], a
	ret
