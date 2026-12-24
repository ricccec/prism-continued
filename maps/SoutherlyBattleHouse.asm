SoutherlyBattleHouse_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

EVAR_ROUND_NUMBER EQU EVAR_TEMP

SoutherlyBattleHouseNPC:
	opentext
	checkevent EVENT_SOUTHERLY_BATTLE_HOUSE_HOLDING_PRIZE
	sif true, then
		clearevent EVENT_SOUTHERLY_BATTLE_HOUSE_HOLDING_PRIZE
		writetext .holding_prize_text
		jump .give_prize
	sendif
	writetext .introduction_text
	yesorno
	sif false
		jumptext .declined_text
	showtext .accepted_text
	applymovement 2, .GuardMoveOut
	applymovement PLAYER, .PlayerEnterStamina
	setlasttalked 3
	writebyte 0
	writeeventvar EVAR_ROUND_NUMBER
	jump .handleLoop

.loop
	applymovement 3, .TrainerWalkOut
	applymovement 2, .GuardWalkToHeal
	special HealParty
	special Special_BattleTowerFade
	playwaitsfx SFX_HEAL_POKEMON
	special FadeInPalettes
	applymovement 2, .GuardWalkawayHeal
.handleLoop
	callasm LoadBattleHouseTrainerData
	applymovement 3, .TrainerWalkIn
	opentext
	trainertext 0
	waitbutton
	closetext
	loadmemtrainer
	startbattle
	reloadmap
	sif true, then
		scall .exit
		jumptext .challenge_lost_text
	sendif
	opentext
	trainertext 2
	waitbutton
	closetext
	inceventvar EVAR_ROUND_NUMBER
	readeventvar EVAR_ROUND_NUMBER
	if_less_than 7, .loop
	scall .exit
	opentext
	writetext .challenge_won_text
.give_prize
	verbosegiveitem BIG_NUGGET
	waitbutton
	sif true
		closetextend
	setevent EVENT_SOUTHERLY_BATTLE_HOUSE_HOLDING_PRIZE
	jumptext .come_back_later_text

.exit
	pause 30
	warpfacing UP, SOUTHERLY_BATTLE_HOUSE, 3, 7
	special HealParty
	end

.GuardWalkawayHeal
	step_left
	step_left
	step_left
	step_left
	step_left
	turn_head_right
	step_end

.GuardWalkToHeal
	step_right
	step_right
	step_right
	step_right
	step_right
	turn_head_up
	step_end

.TrainerWalkOut
	step_right
	step_right
	step_right
	step_right
	step_right
	step_up
	step_end

.TrainerWalkIn
	step_down
	step_left
	step_left
	step_left
	step_left
	step_left
	step_end

.PlayerEnterStamina
	step_up
	step_up
	step_right
	step_right
	step_right
	step_right
	step_right
.GuardMoveOut
	step_up
	step_up
	turn_head_right
	step_end

.introduction_text
	ctxt "Benvenuti alla"
	line "Stamina Challenge!"

	para "Affronterai 7"
	line "duri Allenatori"
	cont "di fila."

	para "Se arrivi fino in"
	line "fondo, avrai un"
	para "premio molto"
	line "speciale!"

	para "Vuoi fare un"
	line "tentativo?"
	done

.accepted_text
	ctxt "Bene, entra pure!"
	sdone

.declined_text
	ctxt "Va bene, torna a"
	line "trovarci!"
	done

.challenge_won_text
	ctxt "Hai vinto!"

	para "Ecco il tuo"
	line "premio!"
	prompt

.challenge_lost_text
	ctxt "Che peccato."

	para "Riprova un'altra"
	line "volta!"
	done

.come_back_later_text
	ctxt "Visto che non hai"
	line "spazio per il"
	para "premio, te lo"
	line "tengo da parte"
	cont "per un po'."

	para "Torna più tardi a"
	line "ritirarlo."
	done

.holding_prize_text
	ctxt "Sei qui per il"
	line "tuo premio?"

	para "Eccolo!"
	done

LoadBattleHouseTrainerData:
	ldh a, [hScriptVar]
	ld bc, SoutherlyBattleHouse_TrainerDataEnd - SoutherlyBattleHouse_TrainerData
	ld hl, SoutherlyBattleHouse_TrainerData
	rst AddNTimes
	ld a, [hli]
	ld [wMap2ObjectSprite], a
	ld [wUsedSprites + 4], a
	ldh [hUsedSpriteIndex], a
	ld a, [hli]
	ld [wMap2ObjectColor], a
	ld a, [wUsedSprites + 5]
	ldh [hUsedSpriteTile], a
	ld de, wTempTrainerClass
	ld bc, 8
	rst CopyBytes
	ld a, [wScriptBank]
	ld [wTempTrainerBank], a
	jpba GetUsedSprite

MACRO battlehousetrainer
	db SPRITE_\1, PAL_OW_\2 ; sprite, color
	db \3, \4 ; class, id
	dw \5, \6, \7 ; text before, win, after
	ENDM

SoutherlyBattleHouse_TrainerData:
	battlehousetrainer BEAUTY,        GREEN, BEAUTY,        6, StaminaTrainer1EncounterText, StaminaTrainer1DefeatedText, StaminaTrainer1AfterText
SoutherlyBattleHouse_TrainerDataEnd:
	battlehousetrainer SUPER_NERD,    BLUE,  SUPER_NERD,    9, StaminaTrainer2EncounterText, StaminaTrainer2DefeatedText, StaminaTrainer2AfterText
	battlehousetrainer YOUNGSTER,     BLUE,  YOUNGSTER,     5, StaminaTrainer3EncounterText, StaminaTrainer3DefeatedText, StaminaTrainer3AfterText
	battlehousetrainer PSYCHIC,       BLUE,  PSYCHIC_T,     8, StaminaTrainer4EncounterText, StaminaTrainer4DefeatedText, StaminaTrainer4AfterText
	battlehousetrainer COOLTRAINER_M, RED,   COOLTRAINERM, 11, StaminaTrainer5EncounterText, StaminaTrainer5DefeatedText, StaminaTrainer5AfterText
	battlehousetrainer FIREBREATHER,  BLUE,  FIREBREATHER, 10, StaminaTrainer6EncounterText, StaminaTrainer6DefeatedText, StaminaTrainer6AfterText
	battlehousetrainer COOLTRAINER_M, RED,   COOLTRAINERM, 12, StaminaTrainer7EncounterText, StaminaTrainer7DefeatedText, StaminaTrainer7AfterText

StaminaTrainer1EncounterText:
	ctxt "Sto facendo usare"
	line "ai miei #mon"
	para "una nuova mossa"
	line "che ho scoperto!"
	done

StaminaTrainer1DefeatedText:
	ctxt "Mangiacciaio è"
	line "forte, ma tu sei"
	cont "meglio!"
	done

StaminaTrainer1AfterText:
	ctxt "Un giorno scoprirò"
	line "altre mosse!"
	done

StaminaTrainer2EncounterText:
	ctxt "Stavo aspettando"
	line "proprio questo!"
	done

StaminaTrainer2DefeatedText:
	ctxt "Ne è valsa la"
	line "pena!"
	done

StaminaTrainer2AfterText:
	ctxt "Grazie per non"
	line "esserti arreso!"
	done

StaminaTrainer3EncounterText:
	ctxt "Hmmm? Ci"
	line "conosciamo?"
	done

StaminaTrainer3DefeatedText:
	ctxt "Ma tu chi sei?"
	done

StaminaTrainer3AfterText:
	ctxt "Davvero?"

	para "Tuo padre è"
	line "Lance?"
	done

StaminaTrainer4EncounterText:
	ctxt "La stella della"
	line "mia squadra è"
	cont "Weavile!"
	done

StaminaTrainer4DefeatedText:
	ctxt "Non mi ha salvato!"
	done

StaminaTrainer4AfterText:
	ctxt "La prossima volta"
	line "ti sistemiamo!"
	done

StaminaTrainer5EncounterText:
	ctxt "Oh, ciao."

	para "Facciamo una"
	line "lotta veloce."

	para "Mica avrai"
	line "qualcosa di"
	para "importante da"
	line "fare, no?"
	done

StaminaTrainer5DefeatedText:
	ctxt "Oh. Beh, non mi"
	line "hai colpito."
	done

StaminaTrainer5AfterText:
	ctxt "Devi avere un"
	line "sacco di tempo"
	para "libero per venire"
	line "fin qui."

	para "Vai a salvare il"
	line "mondo, o che so"
	cont "io."
	done

StaminaTrainer6EncounterText:
	ctxt "BURN, BABY, BURN!"

	para "<...> <...> <...>"
	line "<...> <...> <...>"

	para "Se dico altro,"
	line "rischio di violare"
	cont "il copyright!"
	done

StaminaTrainer6DefeatedText:
	ctxt "Agh! Disco e fuoco"
	line "non vanno"
	cont "d'accordo!"
	done

StaminaTrainer6AfterText:
	ctxt "Ricordate, bimbi:"
	line "sputate fuoco con"
	cont "responsabilità!"
	done

StaminaTrainer7EncounterText:
	ctxt "Mi annoio."

	para "Facciamo una"
	line "lotta!"
	done

StaminaTrainer7DefeatedText:
	ctxt "<...>e ora mi annoio"
	line "di nuovo."
	done

StaminaTrainer7AfterText:
	ctxt "<...>che noia."
	done

SoutherlyBattleHouse_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def 9, 6, 3, SOUTHERLY_CITY
	warp_def 9, 7, 3, SOUTHERLY_CITY

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 2
	person_event SPRITE_OFFICER, 6, 3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, SoutherlyBattleHouseNPC, -1
	person_event SPRITE_TEACHER, 2, 14, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, -1
