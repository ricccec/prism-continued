Route85_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route85DirectionsSign:
	ctxt "<LEFT> Phacelia Town"
	next "<RIGHT> Caverne"
	nl   "  Firelight"
	done

Route85EntranceSign:
	ctxt "Caverne Firelight"
	next "Entrata"
	done

Route85_Trainer_1:
	trainer EVENT_ROUTE_85_TRAINER_1, BIRD_KEEPER, 3, .before_battle_text, .battle_won_text, NULL, .Script

.Script:
	end_if_just_battled
	opentext
	checkevent EVENT_ARRESTED_PALETTE_BLACK
	sif false
		jumptext .after_battle_undercover_text
	jumptext .after_battle_not_undercover_text

.before_battle_text
	ctxt "Eh? Sei dei"
	line "Palette Patroller?"
	done

.battle_won_text
	ctxt "Non ci credo, ho"
	line "perso contro un"
	para "Palette"
	line "Patroller!"
	done

.after_battle_not_undercover_text
	ctxt "La lotta con un"
	line "Palette Patroller"
	cont "mi ha sfinito!"
	done

.after_battle_undercover_text
	ctxt "Pare che lo scopo"
	line "della tua banda"
	para "sia solo perdere"
	line "tempo."

	para "<...>"

	para "<...>Aspetta."

	para "E allora perché"
	line "la polizia vi"
	cont "sta cercando?"
	done

Route85_Trainer_2:
	trainer EVENT_ROUTE_85_TRAINER_2, PSYCHIC_T, 3, .before_battle_text, .battle_won_text, NULL, .Script

.Script:
	end_if_just_battled
	checkevent EVENT_ARRESTED_PALETTE_BLACK
	sif false
		jumptext .after_battle_undercover_text
	jumptext .after_battle_not_undercover_text

.before_battle_text
	ctxt "Stai cercando il"
	line "tuo compare?"
	done

.battle_won_text
	ctxt "Va bene, non ti"
	line "intralcio più."
	done

.after_battle_not_undercover_text
	ctxt "Quei Palette"
	line "Patroller mi"
	cont "fanno paura."

	para "Ho sentito che"
	line "fanno quel che"
	para "vogliono senza"
	line "pensare alle"
	cont "conseguenze."
	done

.after_battle_undercover_text
	ctxt "Finché non mi"
	line "riguarda, non"
	para "denuncerò le"
	line "vostre"
	cont "marachelle."
	done

Route85Officer:
	faceplayer
	opentext
	writetext .officer_text
	writetext .black_text
	stopfollow
	warp PHACELIA_POLICE_F2, 3, 1
	spriteface PLAYER, LEFT
	spriteface 2, RIGHT
	opentext
	writetext .need_suit_back_text
	callasm .restore_sprite
	setevent EVENT_ROUTE_85_POLICEMAN_GONE
	clearevent EVENT_IN_UNDERCOVER_MISSION
	clearevent EVENT_PALETTE_BLACK_FOLLOWING
	setevent EVENT_ARRESTED_PALETTE_BLACK
	closetext
	callasm CancelMapSign
	opentext
	writetext .after_arrest_text
	givetm HM_ROCK_SMASH + RECEIVED_TM
	jumptext .after_giving_HM_text

.restore_sprite
	ld a, [wSavedPlayerCharacteristics2]
	ld [wPlayerGender], a
	ret

.officer_text
	ctxt "Agente: Ottimo"
	line "lavoro. Sapevo"
	cont "che ce l'avresti"
	cont "fatta."
	sdone

.black_text
	ctxt "Black: Come ho"
	line "fatto a cascarci?"
	sdone

.need_suit_back_text
	ctxt "Mi serve indietro"
	line "quella divisa."
	sdone

.after_arrest_text
	ctxt "La guardia davanti"
	line "alla Palestra"
	para "della cava ora ti"
	line "farà passare."

	para "Accetta anche"
	line "questo regalo."
	sdone

.after_giving_HM_text
	ctxt "La MN05 è"
	line "Spaccaroccia."

	para "Con questa potrai"
	line "frantumare le"
	cont "rocce friabili."

	para "Però ti servirà"
	line "la Medaglia della"
	para "città prima di"
	line "poterla usare!"
	done

Route85PaletteBlack:
	faceplayer
	checkevent EVENT_PALETTE_BLACK_FOLLOWING
	sif true
		jumptext .already_following_text
	setevent EVENT_PALETTE_BLACK_FOLLOWING
	clearevent EVENT_ROUTE_85_POLICEMAN_GONE
	follow PLAYER, 7
	appear 6
	jumptext .text

.text
	ctxt "Ehi."

	para "Sto solo facendo"
	line "una pausa."

	para "<...>"

	para "Eh? Come?"

	para "Hai trovato il"
	line "nostro capo,"
	cont "davvero?"

	para "Fai strada."
	done

.already_following_text
	ctxt "Allora, andiamo"
	line "o no?"
	done

Route85_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 7, 7, 2, PHACELIA_EAST_EXIT
	warp_def 6, 61, 2, ROUTE_82_MONKEY
	warp_def 3, 57, 1, FIRELIGHT_F1

.CoordEvents: db 0

.BGEvents: db 2
	signpost 11, 16, SIGNPOST_LOAD, Route85DirectionsSign
	signpost 7, 56, SIGNPOST_LOAD, Route85EntranceSign

.ObjectEvents: db 9
	person_event SPRITE_BIRDKEEPER, 8, 30, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_TRAINER, 3, Route85_Trainer_1, -1
	person_event SPRITE_PSYCHIC, 9, 44, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8, PERSONTYPE_TRAINER, 2, Route85_Trainer_2, -1
	person_event SPRITE_ROCK, 7, 57, SPRITEMOVEDATA_SUDOWOODO, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_ROCK, 15, 40, SPRITEMOVEDATA_SUDOWOODO, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_OFFICER, 8, 7, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 5, Route85Officer, EVENT_ROUTE_85_POLICEMAN_GONE
	person_event SPRITE_PALETTE_PATROLLER, 9, 52, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_OW_SILVER, PERSONTYPE_SCRIPT, 5, Route85PaletteBlack, EVENT_ARRESTED_PALETTE_BLACK
	person_event SPRITE_POKE_BALL, 13, 61, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_STEEL_EATER, 0, EVENT_ROUTE_85_TM_STEEL_EATER
	person_event SPRITE_POKE_BALL, 15, 43, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_ROLLOUT, 0, EVENT_ROUTE_85_TM_ROLLOUT
	person_event SPRITE_FRUIT_TREE, 6, 44, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_FRUITTREE, 3, SITRUS_TREE_2, -1
