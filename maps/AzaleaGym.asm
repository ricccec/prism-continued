AzaleaGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AzaleaGymSign:
	ctxt "Palestra #mon"
	line "di Azalina"

	para "Capopalestra:"
	line "Raffaello"
	done

AzaleaGym_Trainer_1:
	trainer EVENT_AZALEA_GYM_TRAINER_1, LASS, 4, .before_battle_text, AzaleaGym_OhMyGoodnessText

	ctxt "Hai messo su una"
	line "bella squadra."

	para "Ti ammiro."
	done

.before_battle_text
	ctxt "Non ti faremo"
	line "mai sfidare il"
	cont "Capopalestra!"
	done

AzaleaGym_Trainer_2:
	trainer EVENT_AZALEA_GYM_TRAINER_2, BUG_CATCHER, 8, .before_battle_text, .battle_won_text

	ctxt "Mi sa che devo"
	line "allenarmi ancora!"
	done

.before_battle_text
	ctxt "I #mon di tipo"
	line "Coleottero si"
	cont "evolvono presto."

	para "Così diventano"
	line "forti prima."
	done

.battle_won_text
	ctxt "Però evolversi"
	line "non basta!"
	done

AzaleaGym_Trainer_3:
	trainer EVENT_AZALEA_GYM_TRAINER_3, BUG_CATCHER, 7, .before_battle_text, .battle_won_text

	ctxt "Ho conosciuto una"
	line "ragazza che adora"
	cont "i tipi Coleottero."
	done

.before_battle_text
	ctxt "I tipi Coleottero"
	line "spaccano!"

	para "E ora ti arriva"
	line "la prova!"
	done

.battle_won_text
	ctxt "Beh, sei in gamba,"
	line "non c'è dubbio."
	done

AzaleaGym_Trainer_4:
	trainer EVENT_AZALEA_GYM_TRAINER_4, LASS, 5, .before_battle_text, AzaleaGym_OhMyGoodnessText

	ctxt "Che vergogna,"
	line "ho perso."
	done

.before_battle_text
	ctxt "Aspetta!"

	para "Non correre da"
	line "Raffaello: prima"
	cont "sfida noi!"
	done

AzaleaGym_Trainer_5:
	trainer EVENT_AZALEA_GYM_TRAINER_5, BUG_CATCHER, 9, .before_battle_text, .battle_won_text

	ctxt "Possiamo solo"
	line "crescere e"
	para "migliorare,"
	line "come squadra."
	done

.before_battle_text
	ctxt "Sono cresciuto"
	line "coi miei #mon."

	para "Non saprei"
	line "immaginarmi"
	cont "diversamente."
	done

.battle_won_text
	ctxt "Urrgggh!"
	done

AzaleaGymBugsy:
	faceplayer
	opentext
	checkflag ENGINE_HIVEBADGE
	sif true
		jumptext .after_battle_text
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer BUGSY, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	setflag ENGINE_HIVEBADGE
	playmusic MUSIC_JOHTO_GYM
	writetext .before_giving_TM_text
	givetm TM_MEGAHORN + RECEIVED_TM
	jumptext .after_giving_TM_text

.before_battle_text
	ctxt "Sono Raffaello."

	para "Coi #mon"
	line "Coleottero non"
	cont "perdo mai!"

	para "Puoi considerarmi"
	line "la massima"
	para "autorità sui tipi"
	line "Coleottero!"

	para "Ho imparato tanto"
	line "negli anni:"
	para "lascia che te lo"
	line "dimostri."
	sdone

.battle_won_text
	ctxt "Incredibile!"

	para "C'è sempre"
	line "qualcosa di nuovo"
	para "da imparare sui"
	line "tipi Coleottero!"

	para "Prendi la"
	line "Medaglia Alveare!"
	done

.received_badge_text
	ctxt "<PLAYER> riceve"
	line "Medaglia Alveare."
	done

.before_giving_TM_text
	ctxt "Accetta anche"
	line "questo regalo:"
	cont "te lo meriti."
	sdone

.after_giving_TM_text
	ctxt "Questa MT"
	line "Coleottero va bene"
	para "per ogni #mon"
	line "con le corna."

	para "Così anche altri"
	line "#mon potranno"
	para "sfruttare il"
	line "potere dei"
	cont "Coleottero!"
	done

.after_battle_text
	ctxt "I tipi Coleottero"
	line "sono un mondo."

	para "Hanno infiniti"
	line "misteri ancora"

	para "tutti da"
	line "esplorare."
	done

AzaleaGymGuide:
	ctxt "Ehi, sfidante!"

	para "Raffaello sa"
	line "tutto sui #mon"
	cont "Coleottero!"

	para "Prova a batterli"
	line "con tipi Fuoco"
	cont "e Volante!"
	done

AzaleaGym_OhMyGoodnessText:
	; this is used by more than one trainer
	ctxt "Oh, santo cielo<...>"
	done

AzaleaGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $f, $4, 4, AZALEA_TOWN
	warp_def $f, $5, 4, AZALEA_TOWN

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 13, 3, SIGNPOST_TEXT, AzaleaGymSign
	signpost 13, 6, SIGNPOST_TEXT, AzaleaGymSign

.ObjectEvents
	db 7
	person_event SPRITE_LASS, 10, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, AzaleaGym_Trainer_1, -1
	person_event SPRITE_BUG_CATCHER, 3, 5, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, AzaleaGym_Trainer_2, -1
	person_event SPRITE_BUG_CATCHER, 2, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, AzaleaGym_Trainer_3, -1
	person_event SPRITE_LASS, 10, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, AzaleaGym_Trainer_4, -1
	person_event SPRITE_BUG_CATCHER, 8, 1, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, AzaleaGym_Trainer_5, -1
	person_event SPRITE_BUGSY, 7, 5, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, AzaleaGymBugsy, -1
	person_event SPRITE_GYM_GUY, 13, 7, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, AzaleaGymGuide, -1
