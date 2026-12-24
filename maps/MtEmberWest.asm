MtEmberWest_MapScriptHeader::
 ;trigger count
	db 0
 ;callback count
	db 0

; ***** Event header *****
MtEmberWest_MapEventHeader:: db 0, 0

.Warps
	db 1
	warp_def 5, 14, 2, MT_EMBER_SMALL_ROOM

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 19,  7, SIGNPOST_LOAD, MtEmberWestDirectionsSign
	signpost 77, 13, SIGNPOST_TEXT, MtEmberWestBeachSign

.ObjectEvents
	db 14
	person_event SPRITE_CAMPER, 4, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 3, MtEmberWest_Trainer_1, -1
	person_event SPRITE_MINER, 17, 5, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, MtEmberWest_Trainer_2, -1
	person_event SPRITE_GRAMPS, 38, 15, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 2, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MtEmberWest_NPC_1, -1
	person_event SPRITE_BIRDKEEPER, 44, 13, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, MtEmberWest_Trainer_3, -1
	person_event SPRITE_CAMPER, 50, 11, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 4, MtEmberWest_Trainer_4, -1
	person_event SPRITE_COOLTRAINER_F, 54, 16, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, MtEmberWest_Trainer_5, -1
	person_event SPRITE_HIKER, 59, 5, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 0, MtEmberWest_Trainer_6, -1
	person_event SPRITE_R_BEAUTY, 66, 18, SPRITEMOVEDATA_STANDING_DOWN, 3, 2, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MtEmberWest_NPC_2, -1
	person_event SPRITE_PICNICKER, 69, 14, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 1, MtEmberWest_Trainer_7, -1
	person_event SPRITE_TEACHER, 74, 6, SPRITEMOVEDATA_WANDER, 3, 2, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, MtEmberWest_NPC_3, -1
	person_event SPRITE_R_JUGGLER, 36, 14, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, MtEmberWest_Script_Juggler, -1
	person_event SPRITE_POKE_BALL, 49, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 2, HYPER_POTION, EVENT_MT_EMBER_WEST_ITEM_1
	person_event SPRITE_ROCK, 75, 5, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_ROCK, 75, 17, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1

; ***** Map callbacks *****

; ***** Scripts *****

MtEmberWest_Script_Juggler:
	; After prize given dialogue
	checkevent EVENT_GOT_PRIZE_FROM_MT_EMBER_WEST_JUGGLER
	sif true
		jumptextfaceplayer .AfterText2
	; Gave prize dialogue
	checkevent EVENT_MT_EMBER_WEST_JUGGLER_BEATEN
	sif true
		jump .Beaten
	; Check all trainers have been beaten
	checkevent EVENT_MT_EMBER_WEST_TRAINER_1
	sif false
		jumptextfaceplayer .IntroText
	checkevent EVENT_MT_EMBER_WEST_TRAINER_2
	sif false
		jumptextfaceplayer .IntroText
	checkevent EVENT_MT_EMBER_WEST_TRAINER_3
	sif false
		jumptextfaceplayer .IntroText
	checkevent EVENT_MT_EMBER_WEST_TRAINER_4
	sif false
		jumptextfaceplayer .IntroText
	checkevent EVENT_MT_EMBER_WEST_TRAINER_5
	sif false
		jumptextfaceplayer .IntroText
	checkevent EVENT_MT_EMBER_WEST_TRAINER_6
	sif false
		jumptextfaceplayer .IntroText
	checkevent EVENT_MT_EMBER_WEST_TRAINER_7
	sif false
		jumptextfaceplayer .IntroText
	; All trainers beaten: prompt battle
	opentext
	writetext .QuestionText
	yesorno
	sif false
		jumptext .RefusedText
	; Start battle
	writetext .BeforeBattleText
	waitbutton
	closetext
	loadtrainer JUGGLER, 5
	winlosstext .BeatenText, 0
	startbattle
	reloadmapafterbattle
	setevent EVENT_MT_EMBER_WEST_JUGGLER_BEATEN
.Beaten:
	faceplayer
	opentext
	writetext .GivePrizeText
	;promptbutton
	;verbosegiveitem PROTECT_PADS
	;iffalse_endtext
	setevent EVENT_GOT_PRIZE_FROM_MT_EMBER_WEST_JUGGLER
	closetext
	end

.IntroText:
	ctxt "Da Lottatrice, mi"
	line "alleno duramente"
	cont "ogni giorno."

	para "C'è qualcosa di"
	line "intenso in te."

	para "Sai battere tutti"
	line "gli Allenatori di"
	cont "questo faro?"

	para "Se ci riesci,"
	line "lotterò con te."
	done

.QuestionText:
	ctxt "Quindi hai battuto"
	line "l'intera torre?"

	para "Allora ti resta"
	line "una sfidante: io,"
	cont "allieva di Furio!"

	para "Si comincia?"
	done

.RefusedText:
	ctxt "Torno ad allenarmi"
	line "da sola<...>"
	done

.BeforeBattleText:
	ctxt "Da dietro i miei"
	line "Paracolpi,"
	cont "attacco! Ki-yaah!"
	done

.BeatenText:
	ctxt "Hai sfondato la"
	line "mia difesa!"
	done

.GivePrizeText:
	ctxt "La tua squadra è"
	line "formidabile!"

	para "Ma puoi diventare"
	line "ancora più forte."

	para "Questi Paracolpi"
	line "ti faranno"

	para "colpire il nemico"
	line "senza subire"
	cont "danni al contatto."
	done

.AfterText2:
	ctxt "Bruno dei Super-"
	line "quattro è un lot-"
	cont "tatore come me."

	para "Diventare forte"
	line "come lui: ecco il"
	cont "mio obiettivo."
	done

; ***** Trainers *****

MtEmberWest_Trainer_1:
	trainer EVENT_MT_EMBER_WEST_TRAINER_1, CAMPER, 5, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "Mi sono fatto"
	line "tutta la salita"
	cont "per prendere un"
	cont "#mon raro!"
	done

.battle_won_text
	ctxt "Dovevo restare"
	line "in spiaggia<...>"
	done

MtEmberWest_Trainer_2:
	trainer EVENT_MT_EMBER_WEST_TRAINER_2, MINER, 7, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.battle_won_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

MtEmberWest_Trainer_3:
	trainer EVENT_MT_EMBER_WEST_TRAINER_3, MINER, 7, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.battle_won_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

MtEmberWest_Trainer_4:
	trainer EVENT_MT_EMBER_WEST_TRAINER_4, MINER, 7, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.battle_won_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

MtEmberWest_Trainer_5:
	trainer EVENT_MT_EMBER_WEST_TRAINER_5, MINER, 7, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.battle_won_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

MtEmberWest_Trainer_6:
	trainer EVENT_MT_EMBER_WEST_TRAINER_6, MINER, 7, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.battle_won_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

MtEmberWest_Trainer_7:
	trainer EVENT_MT_EMBER_WEST_TRAINER_7, MINER, 7, .before_battle_text, .battle_won_text

	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.before_battle_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

.battle_won_text
	ctxt "BLA BLA BLA"
	line "BLA BLA BLA."
	done

; ***** NPCs *****

MtEmberWest_NPC_1:
	ctxt "Hai visto quell'"
	line "albero che blocca"
	cont "la strada?"

	para "Pare che oggi si"
	line "possa tagliare"

	para "anche se nessun"
	line "tuo #mon sa"
	cont "la mossa."

	para "Che epoca"
	line "meravigliosa!"
	done

MtEmberWest_NPC_2:
	ctxt "Vedi quel faro"
	line "laggiù?"

	para "I Guardiani ne"
	line "vietarono la co-"
	cont "struzione, tempo"
	cont "fa."

	para "Chissà dove sono"
	line "adesso, o se"
	para "sono ancora"
	line "vivi<...>"
	done

MtEmberWest_NPC_3:
	ctxt "Prima ho perso"
	line "uno strumento in"
	cont "spiaggia."

	para "Ma mentre lo"
	line "cercavo"

	para "ho trovato"
	line "qualcos'altro!"
	done

; ***** BG events *****

MtEmberWestDirectionsSign:
	text "<DOWN><RIGHT> Via Tizzone"
	next "<DOWN><DOWN> Primisola"
	done

MtEmberWestBeachSign:
	ctxt "Attenzione alle"
	line "frane!"
	done

