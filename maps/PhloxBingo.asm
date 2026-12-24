PhloxBingo_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhloxBingoGranny:
	copybytetovar wBingoCurrentCard
	iffalse .firstcard
	callasm GetNextPendingBingoLine
	sif true
		jumptextfaceplayer PhloxBingoGranny_Text_PrizeWaiting
	callasm GetBingoCardStatus
	anonjumptable
	dw .notdone
	dw .nextcard
	dw .gameover

.notdone
	jumptextfaceplayer PhloxBingoGranny_Text_Instructions

.gameover
	faceplayer
	checkevent EVENT_PHLOX_BINGO_GOT_CARD
	sif true
		scall .completedcard
	jumptext PhloxBingoGranny_Text_NoMoreCards

.nextcard
	faceplayer
	checkevent EVENT_PHLOX_BINGO_GOT_CARD
	sif true
		scall .completedcard
	opentext
	writetext PhloxBingoGranny_Text_WantAnotherCard
	jump .offercard

.firstcard
	faceplayer
	opentext
	writetext PhloxBingoGranny_Text_NoCard
.offercard
	yesorno
	sif false
		jumptext PhloxBingoGranny_Text_WontPlay
	writetext PhloxBingoGranny_Text_GiveCard
	setevent EVENT_PHLOX_BINGO_GOT_CARD
	playsound SFX_DEX_FANFARE_50_79
	appear 4
	scriptstartasm
	ld hl, wBingoCurrentCard
	inc [hl]
	inc hl
	ld bc, 5 ; 2 for wBingoAwardedPrizes and 3 for wBingoMarkedCells
	xor a
	call ByteFill
	scriptstopasm
	waitsfx
	jumptext PhloxBingoGranny_Text_Instructions

.completedcard
	showemote EMOTE_SHOCK, 2, 40
	showtext PhloxBingoGranny_Text_CompletedCard
	clearevent EVENT_PHLOX_BINGO_GOT_CARD
	disappear 4
	pause 15
	end

PhloxBingoAttendant:
	checkevent EVENT_PHLOX_BINGO_GOT_CARD
	sif false
		jumptextfaceplayer PhloxBingoAttendant_Text_NoCard
	callasm GetNextPendingBingoLine
	copyvartobyte wScriptBuffer
	copybytetovar wBingoCurrentCard
	addvar -1
	anonjumptable
	dw .first_card
	dw .second_card
	dw .third_card

.first_card
	copybytetovar wScriptBuffer
	anonjumptable
	dw .noprize
	dw .get_item ;1st line
	dw .get_TM ;2nd line
	dw .get_gold_token ;3rd line
	dw .get_item ;4th line
	dw .get_item ;5th line
	dw .get_TM ;1st column
	dw .get_item ;2nd column
	dw .get_item ;3rd column
	dw .get_item ;4th column
	dw .get_item ;5th column
	dw .get_item ;down diagonal
	dw .get_item ;up diagonal
	dw .get_item ;full card

.prizes_1
	db METAL_POWDER ;1st line
	db 40 ;2nd line
	db 0 ;3rd line
	db RARE_CANDY ;4th line
	db MAX_ELIXIR ;5th line
	db 18 ;1st column
	db PP_UP ;2nd column
	db WHITE_FLUTE ;3rd column
	db HEART_SCALE ;4th column
	db TRADE_STONE ;5th column
	db MAX_REVIVE ;down diagonal
	db EXP_SHARE ;up diagonal
	db SHINY_BALL ;full card

.second_card
	copybytetovar wScriptBuffer
	anonjumptable
	dw .noprize
	dw .get_item ;1st line
	dw .get_item ;2nd line
	dw .get_gold_token ;3rd line
	dw .get_TM ;4th line
	dw .get_item ;5th line
	dw .get_TM ;1st column
	dw .get_item ;2nd column
	dw .get_TM ;3rd column
	dw .get_item ;4th column
	dw .get_item ;5th column
	dw .get_item ;down diagonal
	dw .get_item ;up diagonal
	dw .get_item ;full card

.prizes_2
	db RARE_CANDY ;1st line
	db PINK_BOW ;2nd line
	db 1 ;3rd line
	db 75 ;4th line
	db RED_FLUTE ;5th line
	db 96 ;1st column
	db CAGE_KEY ;2nd column
	db 36 ;3rd column
	db BIG_NUGGET ;4th column
	db TRADE_STONE ;5th column
	db MAX_ELIXIR ;down diagonal
	db PP_UP ;up diagonal
	db GRAPPLE_HOOK ;full card

.third_card
	copybytetovar wScriptBuffer
	anonjumptable
	dw .noprize
	dw .get_TM ;1st line
	dw .get_item ;2nd line
	dw .get_TM ;3rd line
	dw .get_item ;4th line
	dw .get_item ;5th line
	dw .get_gold_token ;1st column
	dw .get_item ;2nd column
	dw .get_TM ;3rd column
	dw .get_item ;4th column
	dw .get_item ;5th column
	dw .get_item ;down diagonal
	dw .get_item ;up diagonal
	dw .get_item ;full card

.prizes_3
	db 64 ;1st line
	db SACRED_ASH ;2nd line
	db 7 ;3rd line
	db PURPLE_FLUTE ;4th line
	db PP_UP ;5th line
	db 2 ;1st column
	db SHELL_BELL ;2nd column
	db 13 ;3rd column
	db SAFE_GOGGLES ;4th column
	db MAX_ELIXIR ;5th column
	db BLACK_FLUTE ;down diagonal
	db ORANGE_FLUTE ;up diagonal
	db MASTER_BALL ;full card

.noprize
	copybytetovar wBingoAwardedPrizes + 1
	sif >=, $10
		jumptextfaceplayer PhloxBingoAttendant_Text_Congratulations
	jumptextfaceplayer PhloxBingoAttendant_Text_NoPrize

.get_item
	scall .get_prize
	itemtotext 0, 0
	writetext PhloxBingoAttendant_Text_GotItem
	playsound SFX_ITEM
	giveitem ITEM_FROM_MEM, 1
	waitsfx
	waitbutton
	iftrue .got_prize
	jumptext PhloxBingoAttendant_Text_NoRoomForPrize

.get_TM
	scall .get_prize
	writetext PhloxBingoAttendant_Text_GotTM
	playsound SFX_ITEM
	givetmnomessage 0
	waitsfx
	waitbutton
.got_prize
	copybytetovar wScriptBuffer
	addvar -1
	callasm MarkBingoPrizeAwarded
	sif =, 12, then
		jumptext PhloxBingoAttendant_Text_Congratulations
	sendif
	jumptext PhloxBingoAttendant_Text_EndPrize

.get_gold_token
	scall .get_prize
	pushvar
	writetext PhloxBingoAttendant_Text_GotGoldToken
	playsound SFX_ITEM
	giveitem GOLD_TOKEN, 1
	waitsfx
	waitbutton
	sif false, then
		popvar
		jumptext PhloxBingoAttendant_Text_NoRoomForPrize
	sendif
	popvar
	loadarray .gold_token_event_flags
	readarrayhalfword 0
	setevent -1
	jump .got_prize

.gold_token_event_flags
	dw EVENT_FIRST_BINGO_CARD_GOLD_TOKEN
.gold_token_event_flagsEntrySizeEnd:
	dw EVENT_SECOND_BINGO_CARD_GOLD_TOKEN
	dw EVENT_THIRD_BINGO_CARD_GOLD_TOKEN

.get_prize
	addvar -1
	pushvar
	copybytetovar wBingoCurrentCard
	scall .get_prize_list
	popvar
	loadarray -1, 1
	faceplayer
	opentext
	writetext PhloxBingoAttendant_Text_GotPrize
	readarray 0
	end

.get_prize_list
	writehalfword .prizes_1
	sif =, 1
		end
	writehalfword .prizes_2
	sif =, 2
		end
	writehalfword .prizes_3
	end

PhloxBingoCard:
	checkevent EVENT_PHLOX_BINGO_GOT_CARD
	sif false
		end
	callasm PlayBingo
	reloadmap
	end

PhloxBingoGranny_Text_NoCard:
	ctxt "Bingo! Bingo!"
	line "BINGO!"

	para "È bello giocare"
	line "a bingo."

	para "Mi faresti"
	line "felicissima se"
	para "facessi una"
	line "partita veloce"
	cont "con me!"

	para "Puoi segnare una"
	line "casella per ogni"
	para "impresa che"
	line "compi. E non"
	para "pensare di potermi"
	line "mentire<...>"

	para "Sono mamma,"
	line "nonna e anche"
	para "bisnonna,"
	line "eh eh eh<...>"

	para "<...>quindi capisco"
	line "quando i ragazzini"
	para "come te dicono"
	line "le bugie!"

	para "Allora, vuoi una"
	line "cartella?"
	done

PhloxBingoGranny_Text_GiveCard:
	ctxt "Grazie di giocare"
	line "con me! Ecco la"
	cont "tua cartella!"
	done

PhloxBingoGranny_Text_Instructions:
	ctxt "Quando completi"
	line "una linea, parla"
	para "con l'uomo al"
	line "bancone per avere"
	cont "il tuo premio."
	done

PhloxBingoGranny_Text_WontPlay:
	ctxt "Non giochi con me?"
	line "Non ho nient'altro"
	cont "da fare<...>"
	done

PhloxBingoGranny_Text_PrizeWaiting:
	ctxt "Hai fatto linea!"
	line "Complimenti!"

	para "Vai al bancone"
	line "laggiù a ritirare"
	cont "il tuo premio!"
	done

PhloxBingoGranny_Text_CompletedCard:
	ctxt "Wow! Hai finito"
	line "tutta la cartella"
	para "e ritirato tutti"
	line "i premi! Ottimo!"

	para "Ora metto via"
	line "questa cartella."
	prompt

PhloxBingoGranny_Text_WantAnotherCard:
	ctxt "Posso darti"
	line "un'altra cartella"
	para "con nuove imprese"
	line "da compiere."

	para "Vuoi un'altra"
	line "cartella?"
	done

PhloxBingoGranny_Text_NoMoreCards:
	ctxt "Ho finito le"
	line "cartelle!"

	para "Grazie di aver"
	line "giocato con me!"
	done

PhloxBingoAttendant_Text_NoCard:
	ctxt "Ti do il benvenuto"
	line "alla Sala Bingo!"

	para "Prendi una"
	line "cartella e vinci"
	cont "premi favolosi!"

	para "La signora seduta"
	line "laggiù ha preso"
	para "le nostre ultime"
	line "cartelle<...> ma te"
	cont "ne darà qualcuna."
	done

PhloxBingoAttendant_Text_GotPrize:
	start_asm
	ldh a, [hScriptVar]
	cp 12
	ld hl, .full_card_text
	ret z
	push bc
	ld bc, wStringBuffer3 - wStringBuffer1
	ld hl, wStringBuffer1
	push hl
	push af
	ld a, "@"
	call ByteFill
	pop af
	ld c, 5
	call SimpleDivide
	bit 1, b
	ld hl, .ordinals
	jr z, .selected_list
	ld hl, .diagonal_names
.selected_list
	call GetNthString
	ld e, l
	ld d, h
	pop hl
	push bc
	call PlaceString
	pop af
	ld hl, .kinds
	call GetNthString
	ld e, l
	ld d, h
	ld hl, wStringBuffer2
	call PlaceString
	pop bc
	ld hl, .text
	ret

.text
	ctxt "Complimenti!"
	line "Hai completato la"
	para "<STRBF2> <STRBF1>!"
	sdone

.full_card_text
	ctxt "Hai finito tutta"
	line "la cartella!"
	cont "Ottimo!"
	sdone

.ordinals
	db "prima@"
	db "seconda@"
	db "terza@"
	db "quarta@"
	db "quinta@"

.kinds
	db "riga@"
	db "colonna@"
	db "diagonale@"

.diagonal_names
	db "giù@"
	db "su@"

PhloxBingoAttendant_Text_NoPrize:
	ctxt "Se completi una"
	line "linea, vieni qui"
	para "a ritirare il"
	line "tuo premio!"
	done

PhloxBingoAttendant_Text_GotItem:
	start_asm
	push bc
	ld hl, wStringBuffer1
	ld [hl], "a"
	inc hl
	ld a, "@"
	ld [hli], a
	ld [hld], a
	push hl
	ld a, [wStringBuffer3]
	ld hl, .vowels
	call IsInSingularArray
	pop hl
	jr nc, .not_vowel
	ld [hl], "n"
.not_vowel
	pop bc
	ld hl, .text
	ret
.vowels
	db "AEIOUaeiou", -1
.text
	ctxt "Hai vinto"
	line "<STRBF3>!"
	done

PhloxBingoAttendant_Text_EndPrize:
	ctxt "Torna quando"
	line "completi un'altra"
	cont "linea!"
	done

PhloxBingoAttendant_Text_NoRoomForPrize:
	ctxt "Ma non hai posto"
	line "per il tuo"
	cont "premio<...>"

	para "Te lo tengo io"
	line "per un po': torna"
	para "dopo aver fatto"
	line "un po' di spazio."
	done

PhloxBingoAttendant_Text_GotTM:
	start_asm
	push bc
	ldh a, [hScriptVar]
	ld c, 10
	call SimpleDivide
	push af
	ld a, b
	add a, "0"
	ld hl, wStringBuffer1
	ld [hli], a
	pop af
	add a, "0"
	ld [hli], a
	ld [hl], "@"
	ld hl, .text
	pop bc
	ret

.text
	ctxt "Hai vinto"
	line "la MT<STRBF1>!"
	done

PhloxBingoAttendant_Text_GotGoldToken:
	ctxt "Hai vinto un"
	line "Gettone d'Oro!"
	done

PhloxBingoAttendant_Text_Congratulations:
	ctxt "Complimenti per"
	line "aver completato"
	cont "la cartella!"
	done

PhloxBingo_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $9, $6, 5, PHLOX_TOWN
	warp_def $9, $7, 5, PHLOX_TOWN

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 3
	person_event SPRITE_GRANNY, 5, 9, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PhloxBingoGranny, -1
	person_event SPRITE_GRAMPS, 6, 0, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PhloxBingoAttendant, -1
	person_event SPRITE_POKEDEX, 5, 8, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, PhloxBingoCard, EVENT_NOT | EVENT_PHLOX_BINGO_GOT_CARD
