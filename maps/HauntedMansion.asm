HauntedMansion_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HauntedMansionGranddaughter:
	ctxt "Questo maniero"
	line "apparteneva a mia"
	cont "nonna."

	para "Mi diceva sempre"
	line "che i colori"
	para "dell'arcobaleno"
	line "in ordine sono"
	para "rosso, grigio,"
	line "blu, giallo,"
	para "marrone e verde"
	line "acqua."

	para "Però non so"
	line "perché me lo"
	cont "ripetesse<...>"
	done

HauntedMansionBlockingBasementGranny:
	ctxt "Non puoi ancora"
	line "scendere qui."

	para "I #mon di"
	line "sotto sono troppo"

	para "forti per te, al"
	line "momento."

	para "Ripassa più"
	line "avanti."
	done

HauntedMansion_Trainer_1:
	trainer EVENT_HAUNTED_MANSION_TRAINER_1, MEDIUM, 2, .before_battle_text, .battle_won_text

	ctxt "Non ce ne andremo,"
	line "anche se i"
	para "fantasmi ci fanno"
	line "scherzi ogni"
	cont "giorno."
	done

.before_battle_text
	ctxt "Ma come hai fatto"
	line "a trovare la"
	para "chiave di"
	line "riserva?"
	done

.battle_won_text
	ctxt "Oh, quella"
	line "chiacchierona di"
	cont "mia nipote<...>"
	done

HauntedMansion_Trainer_2:
	trainer EVENT_HAUNTED_MANSION_TRAINER_2, MEDIUM, 3, .text, .text

.text
	text "<...>"
	done

HauntedMansion_Trainer_3:
	trainer EVENT_HAUNTED_MANSION_TRAINER_3, SAGE, 3, .before_battle_text, .battle_won_text

	ctxt "I fantasmi che"
	line "abitano qui sono"
	para "fastidiosi, ma"
	line "tutti innocui."
	done

.before_battle_text
	ctxt "I fantasmi si"
	line "riprendono la"
	para "terra che spetta"
	line "loro<...>"
	done

.battle_won_text
	ctxt "Questi fantasmi"
	line "non sanno proprio"
	cont "lottare!"
	done

HauntedMansionChestKey1:
	writehalfword EVENT_GOT_BEDROOM_KEY_1
	selse

HauntedMansionChestKey2:
	writehalfword EVENT_GOT_BEDROOM_KEY_2
	sendif

;fallthrough
	opentext
	writetext .opened_text
	checkevent -1
	sif true
		jumptext .empty_text
	verbosegiveitem BEDROOM_KEY, 1
	setevent -1
	endtext

.opened_text
	ctxt "<PLAYER> apre il"
	line "baule<...>"
	sdone

.empty_text
	ctxt "Il baule è"
	line "vuoto!"
	done

HauntedMansionGengar:
	faceplayer
	showtext .text
	playsound SFX_PERISH_SONG
	special Special_BattleTowerFade
	waitsfx
	warp DREAM_SEQUENCE, 34, 2
	end

.text
	ctxt "Ihihih, i sogni"
	line "ora vengono da"
	cont "me!"

	para "Morivo di fame!"

	para "Si va a nanna?"

	para "Ihihih!"
	sdone

HauntedMansionMansionDoor:
	checkitem MANSION_KEY
	sif false
		jumptext .locked_text
	opentext
	writetext .opened_text
	playsound SFX_ENTER_DOOR
	special Special_BattleTowerFade
	waitsfx
	warpfacing UP, HAUNTED_MANSION, 42, 15
	closetextend

.locked_text
	ctxt "La porta è"
	line "chiusa a chiave."
	done

.opened_text
	ctxt "<PLAYER> apre la"
	line "porta con la"
	cont "Mansion Key."
	sdone

HauntedMansionBedroomDoor:
	checkevent EVENT_GOT_BEDROOM_KEY_1
	iffalse .locked
	checkevent EVENT_GOT_BEDROOM_KEY_2
	sif false
.locked
		jumptext .locked_text
	opentext
	writetext .opened_text
	playsound SFX_ENTER_DOOR
	special Special_BattleTowerFade
	waitsfx
	warpfacing UP, HAUNTED_MANSION, 52, 31
	closetextend

.locked_text
	ctxt "Questa porta ha"
	line "due serrature."
	done

.opened_text
	ctxt "<PLAYER> apre la"
	line "porta con le due"
	cont "chiavi."
	sdone

HauntedMansion_MapEventHeader:: db 0, 0

.Warps
	db 24
	warp_def $29, $6, 3, HAUNTED_FOREST
	warp_def $29, $7, 3, HAUNTED_FOREST
	warp_def $3, $5, 8, HAUNTED_MANSION
	warp_def $4, $d, 1, HAUNTED_MANSION
	warp_def $3, $15, 10, HAUNTED_MANSION
	warp_def $7, $2, 12, HAUNTED_MANSION
	warp_def $7, $16, 15, HAUNTED_MANSION
	warp_def $17, $4, 3, HAUNTED_MANSION
	warp_def $17, $5, 3, HAUNTED_MANSION
	warp_def $17, $12, 5, HAUNTED_MANSION
	warp_def $17, $13, 5, HAUNTED_MANSION
	warp_def $5, $20, 6, HAUNTED_MANSION
	warp_def $3, $27, 20, HAUNTED_MANSION
	warp_def $3, $2f, 21, HAUNTED_MANSION
	warp_def $5, $36, 7, HAUNTED_MANSION
	warp_def $f, $2a, 23, HAUNTED_MANSION
	warp_def $f, $2b, 23, HAUNTED_MANSION
	warp_def $1f, $34, 4, HAUNTED_MANSION
	warp_def $1f, $35, 4, HAUNTED_MANSION
	warp_def $2b, $31, 13, HAUNTED_MANSION
	warp_def $3b, $1c, 14, HAUNTED_MANSION
	warp_def $3b, $1d, 14, HAUNTED_MANSION
	dummy_warp $24, $7
	warp_def $37, $2c, 1, HAUNTED_MANSION_BASEMENT

.CoordEvents
	db 0

.BGEvents
	db 4
	signpost 16, 21, SIGNPOST_READ, HauntedMansionChestKey1
	signpost 54, 53, SIGNPOST_READ, HauntedMansionChestKey2
	signpost 35, 7, SIGNPOST_READ, HauntedMansionMansionDoor
	signpost 3, 13, SIGNPOST_READ, HauntedMansionBedroomDoor

.ObjectEvents
	db 11
	person_event SPRITE_TEACHER, 37, 4, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HauntedMansionGranddaughter, -1
	person_event SPRITE_POKE_BALL, 7, 11, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 2, SUPER_REPEL, EVENT_HAUNTED_MANSION_ITEM_SUPER_REPELS
	person_event SPRITE_POKE_BALL, 16, 7, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_DREAM_EATER, 0, EVENT_HAUNTED_MANSION_TM
	person_event SPRITE_POKE_BALL, 50, 26, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, SPELL_TAG, EVENT_HAUNTED_MANSION_ITEM_SPELL_TAG
	person_event SPRITE_POKE_BALL, 7, 50, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, RARE_CANDY, EVENT_HAUNTED_MANSION_ITEM_RARE_CANDY
	person_event SPRITE_POKE_BALL, 7, 37, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, REAPER_CLOTH, EVENT_HAUNTED_MANSION_ITEM_REAPER_CLOTH
	person_event SPRITE_GENGAR, 24, 52, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, HauntedMansionGengar, EVENT_HAUNTED_FOREST_GENGAR
	person_event SPRITE_GRANNY, 12, 42, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 1, HauntedMansion_Trainer_1, -1
	person_event SPRITE_GRANNY, 20, 18, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 1, HauntedMansion_Trainer_2, -1
	person_event SPRITE_SAGE, 44, 50, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, HauntedMansion_Trainer_3, -1
	person_event SPRITE_GRANNY, 55, 44, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 1, HauntedMansionBlockingBasementGranny, EVENT_RIJON_LEAGUE_WON
