BattleArcadeLobby_MapScriptHeader:

;trigger count
	db 0
;callback count
	db 0

BattleArcadeLobbyBattleNPC:
	opentext
	special PlaceMoneyTopRight
	writetext .enter_text
	menuanonjumptable .menu
	dw .come_back_later
	dw .enter
	dw .instructions
	dw .come_back_later

.instructions
	writetext .instructions_text
	yesorno
	sif false
.come_back_later
		jumptext .come_back_later_text
.enter
	checkcode VAR_PARTYCOUNT
	sif <, 3
		jumptext .three_pokemon_text
	callasm BattleArcadeLobby_LegalityCheck
	sif <, 3
		jumptext .level_forty_text
	checkmoney 0, 500
	sif =, 2
		jumptext .not_enough_money_text
	takemoney 0, 500
	waitsfx ;wait for the text's "click" sound to end
	special PlaceMoneyTopRight
	playwaitsfx SFX_TRANSACTION

.selection_loop
	writetext .select_party_text
	callasm BattleArcadeLobby_LegalityCheck
	callasm ChooseThreePartyMonsForBattle
	sif false, then
		writetext .cancel_challenge_text
		yesorno
		iffalse .selection_loop
		givemoney 0, 500
		jumptext .refund_text
	sendif
	writetext .enter_to_begin_text
	closetext
	applymovement PLAYER, .entrance_movement
	special ClearBGPalettes
	warpsound
	waitsfx
	warp BATTLE_ARCADE_BATTLEROOM, 4, 7
	applymovement PLAYER, .approach_machine
	farscall MainArcadeScript
	applymovement PLAYER, .leave_machine
	warpsound
	waitsfx
	warp BATTLE_ARCADE_LOBBY, 5, 0
	applymovement PLAYER, .exit_movement
	spriteface PLAYER, UP
	jumptext .thanks_for_playing_text

.entrance_movement
	step_right
	step_right
	step_right
	step_up
	step_up
	step_up
	remove_person
	step_end

.exit_movement
	step_down
	step_down
	step_down
	step_left
	step_left
	step_left
	step_end

.approach_machine
	step_left
	step_left
	step_up
	step_up
	step_up
	step_left
	step_end

.leave_machine
	step_right
	step_down
	step_down
	step_down
	step_right
	step_right
	turn_head_down
	remove_person
	step_end

.menu
	db $40 ;flags (?)
	db 4, 4 ;start coordinates (y, x)
	db 11, 19 ;end coordinates (y, x) -- final y - initial y = 2 * items + 1, final x - initial x = longest item + 3
	dw .menu_options
	db 1 ;default option
.menu_options
	db $a0 ;flags 2.0 (??)
	db 3 ;option count
	db "Entra@"
	db "Istruzioni@"
	db "Annulla@"

.enter_text
	ctxt "Questo è l'Arcade"
	line "Lotta! Benvenuti!"

	para "Una sfida costa"
	line "¥500."

	para "Vuoi entrare?"
	done

.instructions_text
	ctxt "Affronterai una"
	line "serie di lotte"
	para "casuali finché la"
	line "tua squadra non"
	cont "sarà sconfitta."

	para "Tra una lotta e"
	line "l'altra i #mon"
	para "recuperano PP e"
	line "problemi di"
	cont "stato, ma non PS."

	para "Le lotte saranno"
	line "via via più"
	cont "difficili."

	para "Alla fine di ogni"
	line "round ricevi"
	para "punti in base"
	line "alla prestazione."

	para "I punti vengono"
	line "moltiplicati per"
	para "il numero del"
	line "round: cerca di"
	para "vincerne tanti"
	line "di fila!"

	para "Alla fine vedrai"
	line "il punteggio"
	para "totale e avrai un"
	line "Biglietto Arcade"
	cont "ogni 300 punti."

	para "Puoi scambiare i"
	line "biglietti al"
	para "banco a destra"
	line "con vari premi."

	para "Allora, vuoi"
	line "entrare? Costa"
	cont "¥500 a sfida."
	done

.come_back_later_text
	ctxt "Va bene, torna"
	line "quando vuoi!"
	done

.three_pokemon_text
	ctxt "Servono almeno"
	line "tre #mon in"
	cont "squadra."

	para "Puoi usare il"
	line "computer qui"
	para "vicino per"
	line "sistemarla."
	done

.level_forty_text
	ctxt "Spiacente, i tuoi"
	line "#mon devono"
	para "essere almeno di"
	line "livello 40."

	para "Puoi usare il"
	line "computer qui"
	para "vicino per"
	line "sistemare la"
	cont "squadra."
	done

.not_enough_money_text
	ctxt "Spiacente, non"
	line "hai abbastanza"
	cont "soldi."
	done

.select_party_text
	ctxt "Scegli i #mon"
	line "con cui vuoi"
	cont "lottare."
	sdone

.cancel_challenge_text
	ctxt "Vuoi davvero"
	line "andartene?"
	done

.refund_text
	ctxt "Ecco il rimborso"
	line "dei tuoi ¥500."

	para "Speriamo di"
	line "vederti alla"
	para "prossima sfida."
	line "A presto!"
	done

.enter_to_begin_text
	ctxt "Magnifico!"

	para "Entra nella sala"
	line "arcade per"
	para "iniziare le"
	line "lotte!"
	sdone

.thanks_for_playing_text
	ctxt "Grazie per aver"
	line "giocato. Torna"
	cont "a trovarci!"
	done

BattleArcadeLobbyInstructionsNPC:
	ctxt "Le lotte qui sono"
	line "del tutto"
	cont "casuali!"

	para "Più vittorie fai"
	line "di fila, più"
	para "Biglietti Arcade"
	line "ricevi."

	para "Puoi scambiarli"
	line "con roba"
	cont "fantastica!"
	done

BattleArcadeLobby_Door:
	ctxt "È chiusa a chiave!"
	line "Un cartello dice:"

	para "RISERVATO AI"
	line "GIOCATORI"
	cont "DELL'ARCADE LOTTA"
	done

BattleArcadeLobby_Machines:
	jumptext .text

.text
	ctxt "È la macchina che"
	line "genera le sfide"
	para "dell'Arcade"
	line "Lotta!"

	para "Hm? C'è del testo"
	line "che lampeggia."

	para "<...>"

	para "TENDA LOTTA v2.0"
	line "[SYSTEM READY]"

	para "Copyright Bill"
	line "Solutions Inc."
	done

BattleArcadeLobby_HighScoreDisplay:
	start_asm
	push bc
	ld hl, wBattleArcadeMaxScore
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a
	push hl
	ld hl, wStringBuffer1
	ld a, $8a
	ldh [hDigitsFlags], a
	predef PrintBigNumber
	ld bc, 0
	pop hl
	ld a, [hli]
	ld d, a
	ld e, [hl]
	ld a, 3
	ldh [hDigitsFlags], a
	ld hl, wStringBuffer3
	predef PrintBigNumber
	ld a, "@"
	ld [wStringBuffer1 + 10], a
	ld [wStringBuffer3 + 3], a
	pop bc
	ld hl, .text
	ret
.text
	ctxt "Record attuali"
	line "dell'Arcade:"

	para "Punti: <STRBF1>"
	line "Round: <STRBF3>"
	done

BattleArcadeLobby_LegalityCheck:
	ld hl, wPartyCount
	ld a, [hli]
	ld c, a
	ld d, a
	ld b, 0
.loop_species
	sla b
	ld a, [hli]
	and a
	jr z, .checked_species
	inc a
	jr z, .checked_species
	cp EGG + 1 ; a has been incremented
	jr z, .checked_species
	set 0, b
.checked_species
	dec c
	jr nz, .loop_species
	ld c, d
	push bc
	ld b, 0
	ld de, wPartyMon2 - wPartyMon1
	ld hl, wPartyMon1Level
.loop_level
	sla b
	ld a, [hl]
	add hl, de
	cp 40
	jr c, .checked_level
	set 0, b
.checked_level
	dec c
	jr nz, .loop_level
	ld a, b
	pop bc
	and b
	ld b, 0
	ld d, b
.loop_bits
	rrca
	jr nc, .no_increment
	inc d
.no_increment
	rl b
	dec c
	jr nz, .loop_bits
	ld a, d
	ldh [hScriptVar], a
	ld a, b
	ld [wBattleTowerLegalPokemonFlags], a
	ret

BattleArcadeLobby_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 9, 5, 1, ROUTE_86
	warp_def 9, 6, 1, ROUTE_86

.CoordEvents
	db 0

.BGEvents
	db 8
	signpost 0, 5, SIGNPOST_TEXT, BattleArcadeLobby_Door
	signpost 2, 4, SIGNPOST_TEXT, BattleArcadeLobby_HighScoreDisplay
	signpost  9,  0, SIGNPOST_LEFT, BattleArcadeLobby_Machines
	signpost  8,  0, SIGNPOST_LEFT, BattleArcadeLobby_Machines
	signpost  7,  0, SIGNPOST_LEFT, BattleArcadeLobby_Machines
	signpost  9, 11, SIGNPOST_RIGHT, BattleArcadeLobby_Machines
	signpost  8, 11, SIGNPOST_RIGHT, BattleArcadeLobby_Machines
	signpost  7, 11, SIGNPOST_RIGHT, BattleArcadeLobby_Machines

.ObjectEvents
	db 3
	person_event SPRITE_LASS, 5, 6, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, BattleArcadeLobbyInstructionsNPC, -1
	person_event SPRITE_RECEPTIONIST, 1, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_MART, 0, MART_BATTLEARCADE, 0, -1
	person_event SPRITE_RECEPTIONIST, 1, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, BattleArcadeLobbyBattleNPC, -1
