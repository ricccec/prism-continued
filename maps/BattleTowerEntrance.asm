BattleTowerEntrance_MapScriptHeader:
; triggers
	db 5
	maptrigger GenericDummyScript
	maptrigger .resume_trigger
	maptrigger .abort_trigger
	maptrigger .reward_trigger
	maptrigger .finished_trigger

; callbacks
	db 1
	dbw MAPCALLBACK_NEWMAP, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_BATTLE_TOWER
	return

.abort_trigger
	priorityjump .abort_script
	end

.resume_trigger
	priorityjump .resume_script
	end

.reward_trigger
	priorityjump .reward_script
	end

.finished_trigger
	priorityjump BattleTower_AbortedOrFinishedBattleTower
	end

.abort_script
	spriteface PLAYER, UP
	opentext
	writetext .abort_text
	callasm BattleTower_ResetWinStreak
	jump BattleTower_AbortedOrFinishedBattleTower

.abort_text
	ctxt "Mi dispiace."

	para "Non hai salvato"
	line "prima di chiudere"
	cont "l'ultima sfida."

	para "Per questo i tuoi"
	line "progressi sono"
	cont "andati persi."

	para "Ora salveremo"
	line "la partita."
	done

.resume_script
	spriteface PLAYER, UP
	opentext
	writetext .resume_text
	callasm BattleTower_LoadChallengeData
	dotrigger 2
	writebyte 1
	callasm SetBattleTowerChallengeState
	callasm SaveGameData
	playwaitsfx SFX_SAVE
	jump BattleTowerReceptionistScript_GoToBattleRoom

.resume_text
	ctxt "Eccoti di nuovo!"

	para "Prima di ripartire"
	line "dobbiamo salvare"
	cont "la partita."
	done

.reward_normal_text:
	ctxt "Congratulazioni!"

	para "Hai sconfitto i 7"
	line "Allenatori: ecco"
	cont "i tuoi BP!"

	para "<PLAYER> riceve"
	line "3 BP!"
	done

.reward_tycoon_text:
	ctxt "Congratulazioni!"

	para "Hai sconfitto i 7"
	line "Allenatori<...>"

	para "E per la gran"
	line "lotta col nostro"
	cont "Asso della Torre<...>"

	para "ti premiamo con"
	line "questi BP!"

	para "<PLAYER> riceve"
	line "20 BP!"
	done

.reward_script
	spriteface PLAYER, UP
	opentext
	callasm BattleTower_CheckDefeatedTycoon
	sif false, then
		writetext .reward_normal_text
		playwaitsfx SFX_2ND_PLACE
		writebyte 3
		callasm BattleTower_GiveBattlePoints
	selse
		callasm BattleTower_IncrementTycoonWinCounter
		writetext .reward_tycoon_text
		playwaitsfx SFX_1ST_PLACE
		writebyte 20
		callasm BattleTower_GiveBattlePoints
	sendif

; fallthrough

BattleTower_AbortedOrFinishedBattleTower:
	opentext
	callasm RestorePartyAfterBattleTower
	domaptrigger BATTLE_TOWER_BATTLE_ROOM, 0
	dotrigger 0
	writebyte 0
	callasm SetBattleTowerChallengeState
	callasm SaveGameData
	playwaitsfx SFX_SAVE
	jump BattleTowerReceptionistScript_Cancel

BattleTower_GiveBattlePoints:
	ldh a, [hScriptVar]
	ldh [hMoneyTemp + 1], a
	xor a
	ldh [hMoneyTemp], a
	ld bc, hMoneyTemp
	jpba GiveBattlePoints

BattleTower_IncrementTycoonWinCounter:
	ld hl, wTowerTycoonsDefeated
	inc [hl]
	ret nz
	inc hl
	inc [hl]
	ret nz
	ld a, $ff
	ld [hld], a
	ld [hl], a
	ret

SetBattleTowerChallengeState:
	sbk BANK(sBattleTowerChallengeState)
	ldh a, [hScriptVar]
	ld [sBattleTowerChallengeState], a
	jp CloseSRAM

BattleTowerReceptionistScript:
	faceplayer
	opentext
	writetext .welcome_text
	checkevent EVENT_BATTLE_TOWER_INTRO
	sif false, then
		setevent EVENT_BATTLE_TOWER_INTRO
.play_intro
		writetext .intro_text
	sendif
	writetext .ask_start_challenge_text
	menuanonjumptable .menu
	dw BattleTowerReceptionistScript_Cancel
	dw BattleTowerReceptionistScript_Continue
	dw .play_intro
IF DEF(DEBUG_MODE)
	dw .DEBUG
ELSE
	dw BattleTowerReceptionistScript_Cancel
ENDC

.DEBUG
	callasm BattleTower_InitChallenge
	callasm BattleTower_DebugTeam
	jump BattleTowerReceptionistScript_AskSave

.menu
	db $40 ; flags
	db 00, 00 ; start coords
	db 07, 14 ; end coords
	dw .options
	db 1 ; default option

.options
	db $a0 ; flags
	db 3
	db "Sfida@"
	db "Spiegazione@"
IF DEF(DEBUG_MODE)
	db "DEBUG @" ;trailing space so there are no shifts between debug and release
ELSE
	db "Annulla@"
ENDC

.welcome_text
	ctxt "Ti do il benvenuto"
	line "alla Torre Lotta!"
	prompt

.intro_text
	ctxt "Qui puoi disputare"
	line "una serie di lotte"
	cont "consecutive."

	para "Entrando sfiderai"
	line "7 Allenatori uno"
	cont "dopo l'altro."

	para "Battili tutti per"
	line "far proseguire la"
	cont "tua striscia!"

	para "Se perdi, la"
	line "striscia finisce."

	para "Batti abbastanza"
	line "Allenatori e forse"
	para "attirerai l'atten-"
	line "zione del nostro"
	cont "Capo!"
	prompt

.ask_start_challenge_text
	ctxt "Vuoi iniziare una"
	line "sfida?"
	done

BattleTowerReceptionistScript_Continue:
	; Do you have at least 3 Pokemon?
	checkcode VAR_PARTYCOUNT
	sif <, 3, then
		writetext BattleTower_NotEnoughPokemonText
		jump BattleTowerReceptionistScript_WaitCancel
	sendif

	; Do you have at least 3 Pokemon that are legal?
	callasm BattleTower_InitChallenge
	writetext BattleTower_ChooseStrengthText

	; Choose either level 50 or open level
	loadmenudata BattleTower_LevelSetMenu
	verticalmenu
	closewindow
	iffalse BattleTowerReceptionistScript_Cancel
	if_equal 3, BattleTowerReceptionistScript_Cancel

	; Do you have enough Pokemon that can participate?
	callasm BattleTower_SetLevelGroup
	callasm CheckAtLeastThreeLegalPokemon
	sif <, 3, then
		writetext BattleTower_NotEnoughPokemonLevelText
		jump BattleTowerReceptionistScript_WaitCancel
	sendif

	; Party menu select
	writetext BattleTower_SelectThreePokemonText
	callasm BattleTower_LegalityCheck
	callasm ChooseThreePartyMonsForBattle
	iffalse BattleTowerReceptionistScript_Cancel
	writetext BattleTower_SaveBeforeText
	yesorno
	iffalse BattleTowerReceptionistScript_Cancel
	callasm BattleTower_SaveGame
	sif false, then
		dotrigger 0
		jump BattleTowerReceptionistScript_Cancel
	sendif
	callasm SetBattleTowerParty

BattleTowerReceptionistScript_AskSave:
	dotrigger 2
	callasm BattleTower_SaveChallengeData
	callasm SaveTheGame

BattleTowerReceptionistScript_GoToBattleRoom:
	domaptrigger BATTLE_TOWER_BATTLE_ROOM, 1
	domaptrigger BATTLE_TOWER_HALLWAY, 0
	domaptrigger BATTLE_TOWER_ELEVATOR, 0
	writetext .follow_me_text
	closetext
	follow 2, PLAYER
	applymovement 2, BattleTowerMovement_ReceptionistWalksUp
	stopfollow
	playsound SFX_ENTER_DOOR
	disappear 2
	applymovement PLAYER, BattleTowerMovement_PlayerStepsUp
	warpcheck
	end

.follow_me_text
	ctxt "Seguimi, prego."
	sdone

BattleTowerMovement_ReceptionistWalksUp:
	step_up
	step_up
	step_up
BattleTowerMovement_PlayerStepsUp:
	step_up
	step_end

BattleTower_LevelSetMenu:
	db $40 ; flags
	db 00, 00 ; start coords
	db 07, 14 ; end coords
	dw .options
	db 1 ; default option

.options
	db $a0 ; flags
	db 3
	db "Livello 50@"
	db "Liv. Libero@"
	db "Annulla@"

BattleTower_NotEnoughPokemonText:
	ctxt "Mi dispiace."

	para "Servono almeno"
	line "3 #mon per"
	cont "partecipare."

	para "Uova e #mon"
	line "leggendari non"
	cont "sono ammessi."
	done

BattleTower_ChooseStrengthText:
	ctxt "Quale sala vuoi"
	line "sfidare?"
	done

BattleTower_NotEnoughPokemonLevelText:
	ctxt "Mi dispiace."

	para "Non hai abbastanza"
	line "#mon di livello"
	cont "pari o inferiore"
	cont "a quello scelto."

	para "Servono almeno"
	line "3 #mon per"
	cont "partecipare."

	para "Uova e #mon"
	line "leggendari non"
	cont "sono ammessi."
	done

BattleTower_SelectThreePokemonText:
	ctxt "Scegli 3 #mon."
	sdone

BattleTower_SaveBeforeText:
	ctxt "Prima di iniziare"
	line "va salvata la"
	cont "partita. Va bene?"
	done

BattleTowerReceptionistScript_WaitCancel:
	pause 30
BattleTowerReceptionistScript_Cancel:
	jumptext .text

.text
	ctxt "Speriamo di"
	line "rivederti presto!"
	sdone

BattleTower_LegalityCheck:
	ld hl, wPartyCount
	ld a, [hli]
	ld c, a
	ld b, 0
.loop
	ld a, [hli]
	callba BattleTower_IsCurSpeciesLegal
	ccf
	rr b
	dec c
	jr nz, .loop
	ld a, [wPartyCount]
	; a = 8 - a
	cpl
	add 8 + 1
.bitShiftLoop
	srl b
	dec a
	jr nz, .bitShiftLoop
	ld a, b
	ld [wBattleTowerLegalPokemonFlags], a
	ret

BattleTowerEntrance_Lass:
	ctxt "Sì! Io e il mio"
	line "Azumarill"
	para "spazzeremo via la"
	line "concorrenza!"

	para "Con il suo faccino"
	line "saremo"
	cont "inarrestabili!"

	para "<...> <...> <...> Eh?"
	line "Questa non è la"
	cont "Sala Gare?"
	done

BattleTowerEntrance_CooltrainerM:
	ctxt "Finalmente hanno"
	line "messo un PC qui."

	para "Prima dovevi"
	line "tornare fino a"
	cont "Phacelia solo per"
	para "cambiare la"
	line "squadra!"
	done

BattleTowerEntrance_CooltrainerF:
	ctxt "C'è una Torre"
	line "Lotta anche a"
	cont "Olivinopoli."

	para "Lì non ammettono"
	line "#mon oltre il"
	cont "livello 40."

	para "Ridicolo! Come"
	line "fai a vincere"
	para "senza i tuoi"
	line "#mon più"
	cont "forti?"
	done

BattleTowerEntrance_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def 7, 3, 3, ROUTE_71_EAST
	warp_def 7, 4, 3, ROUTE_71_EAST
	warp_def 0, 3, 1, BATTLE_TOWER_ELEVATOR

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 5
	person_event SPRITE_RECEPTIONIST, 4, 3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, BattleTowerReceptionistScript, -1
	person_event SPRITE_LASS, 5, 0, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, BattleTowerEntrance_Lass, -1
	person_event SPRITE_COOLTRAINER_M, 7, 1, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, BattleTowerEntrance_CooltrainerM, -1
	person_event SPRITE_COOLTRAINER_F, 6, 6, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, BattleTowerEntrance_CooltrainerF, -1
	person_event SPRITE_RECEPTIONIST, 3, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_MART, 0, MART_BATTLETOWER, 0, -1
