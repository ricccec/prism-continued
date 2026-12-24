LaurelLab_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

LaurelLabFossilCaseNPC:
	faceplayer
	opentext
	checkitem FOSSIL_CASE
	sif true, then
		copybytetovar wFossilCaseCount
		sif true, then
			sif =, 1, then
				writetext .have_one_fossil_text
			selse
				writetext .have_many_fossils_text
			sendif
			yesorno
			sif false
				jumptext .refused_text
			callasm .count_donation_and_take_fossil
			jumptext .donated_text
		sendif
	selse
		checkiteminbox FOSSIL_CASE
		sif false, then
			writetext .give_fossil_case_text
			verbosegiveitem FOSSIL_CASE
		sendif
	sendif
	jumptext .case_given_text

.give_fossil_case_text
	ctxt "Conosco quattro"
	line "fossili di"
	cont "#mon."

	para "Anorith nasce dal"
	line "Fossile Artiglio."

	para "Lileep nasce dal"
	line "Fossile Radice."

	para "Cranidos nasce"
	line "dal Fossile"
	cont "Cranio."

	para "E Shieldon nasce"
	line "dal Fossile"
	cont "Scudo."

	para "I fossili si"
	line "trovano scavando:"
	cont "buona fortuna!"

	para "Ah, ma ti serve un"
	line "posto sicuro dove"
	cont "tenerli."

	para "Tieni, prova"
	line "questo."
	sdone

.case_given_text
	ctxt "Se scavando trovi"
	line "un fossile,"
	para "mettilo nel"
	line "PortaFossili e"
	cont "portalo qui!"
	done

.have_one_fossil_text
	ctxt "Hai un fossile"
	line "nel tuo"
	cont "PortaFossili!"

	para "Se vuoi provare a"
	line "rianimarlo, va'"
	cont "dal mio collega."

	para "O preferisci"
	line "donarlo alla"
	cont "ricerca?"
	prompt

.have_many_fossils_text
	ctxt "Hai @"
	deciram wFossilCaseCount, 1, 2
	ctxt ""
	line "fossili nel tuo"
	cont "PortaFossili!"

	para "Se vuoi provare a"
	line "rianimarli,"
	para "scegline uno e"
	line "va' dal collega."

	para "O preferisci"
	line "donarne uno alla"
	cont "ricerca?"
	prompt

.refused_text
	ctxt "Pazienza, torna"
	line "pure se cambi"
	cont "idea."
	done

.donated_text
	ctxt "Grazie mille per"
	line "la donazione!"
	done

.count_donation_and_take_fossil
	wbk BANK(wDonatedFossils)
	ld hl, wDonatedFossils
	inc [hl]
	jr nz, .counted
	inc hl
	inc [hl]
	jr nz, .counted
	dec [hl]
	dec hl
	dec [hl]
.counted
	wbk BANK(wFossilCaseCount)
	; fallthrough

TakeFossil:
	ld hl, wFossilCaseCount
	dec [hl]
	inc hl
	ld a, [hl]
	push af
.loop
	inc hl
	ld a, [hld]
	ld [hli], a
	inc a
	jr nz, .loop
	pop af
	ret

LaurelLabRevivalScientist:
	faceplayer
	opentext
	writetext .introduction_text
	yesorno
	sif false
		jumptext .rejected_text
	checkitem FOSSIL_CASE
	sif false
.no_fossil
		jumptext .no_fossil_text
	copybytetovar wFossilCaseCount
	iffalse .no_fossil
	checkcode VAR_PARTYCOUNT
	if_less_than 6, .go
	checkcode VAR_BOXSPACE
	sif false
		jumptext .no_room_text
.go
	copybytetovar wFossilCase
	pushvar
	addhalfwordtovar .fossils
	copyvarbytetovar
	scall .appraise
	pullvar
	special Special_FossilPuzzle
	sif false, then
		faceperson PLAYER, LEFT
		popvar
		jumptextfaceplayer .aborted_puzzle_text
	sendif
	callasm .take_fossil_increment_count
	faceplayer
	faceperson PLAYER, LEFT
	opentext
	writetext .here_is_your_mon_text
	playwaitsfx SFX_DEX_FANFARE_140_169
	popvar
	addhalfwordtovar .fossils
	copyvarbytetovar
	givepoke 0, 10
	closetextend

.fossils
	db LILEEP, ANORITH, CRANIDOS, SHIELDON

.take_fossil_increment_count
	call TakeFossil
	ld hl, wFossilsRevived
	inc [hl]
	ret nz
	inc hl
	inc [hl]
	ret nz
	ld a, $ff
	ld [hld], a
	ld [hl], a
	ret

.appraise
	pokenamemem 0, 0
	writetext .this_is_a_mon_text
	writetext .help_me_text
	closetext
	spriteface 2, UP
	checkcode VAR_FACING
	anonjumptable
	dw .end
	dw .step_left_and_up
	dw .end
	dw .look_up

.step_left_and_up
	applymovement 0, .step_left_and_up_movement
.end
	end

.step_left_and_up_movement
	step_left
	step_up
	step_end

.look_up
	applymovement 0, .look_up_movement
	end

.look_up_movement
	turn_head_up
	step_end

.this_is_a_mon_text
	ctxt "Ah! Ecco un"
	line "<STRBF1>!"
	sdone

.help_me_text
	ctxt "Aiutami a"
	line "completare il"
	cont "processo. Vieni!"
	prompt

.introduction_text
	ctxt "Sono uno"
	line "scienziato."

	para "Proprio così, uno"
	line "SCIENZIATO!"

	para "Ho inventato una"
	line "macchina che"
	para "rianima i fossili"
	line "di #mon."

	para "Vuoi che la provi"
	line "sui tuoi?"
	done

.rejected_text
	ctxt "Cosa, non ti fidi"
	line "di<...>"

	para "UNO SCIENZIATO?!"
	done

.no_fossil_text
	ctxt "Non hai fossili."
	line "Non si inganna"
	cont "uno scienziato!"
	done

.aborted_puzzle_text
	ctxt "Cosa? Vuoi"
	line "smettere?"

	para "Va bene, torna"
	line "più tardi se vuoi"
	para "rianimare un"
	line "fossile."
	done

.here_is_your_mon_text
	ctxt "Ha funzionato!"

	para "Ecco il tuo"
	line "<STRBF1>!"
	done

.no_room_text
	ctxt "Non hai posto in"
	line "squadra o nel Box"
	para "per un altro"
	line "#mon!"

	para "Ti aspettavi che"
	line "fallissi?!"
	done

LaurelLab_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $b, $4, 5, LAUREL_CITY
	warp_def $b, $5, 5, LAUREL_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_SCIENTIST, 7, 9, SPRITEMOVEDATA_STANDING_UP, 1, 1, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LaurelLabRevivalScientist, -1
	person_event SPRITE_SCIENTIST, 6, 1, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, LaurelLabFossilCaseNPC, -1
