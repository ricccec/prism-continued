JaeruGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

JaeruGymTrash:
	ctxt "No! Qui non c'è"
	line "che spazzatura."
	done

JaeruGymStatue:
	ctxt "Palestra #mon"
	line "di Jaeru City"

	para "Capo: Sparky"
	done

JaeruGymGuide:
	faceplayer
	checkflag ENGINE_SPARKYBADGE
	sif true
		jumptext .after_defeating_gym_text
	jumptext .before_defeating_gym_text

.before_defeating_gym_text
	ctxt "Come va?"

	para "Sparky è maturato"
	line "negli anni e ha"
	para "trasformato la"
	line "Palestra in un"
	cont "ufficio."

	para "Non so che faccia"
	line "la sua azienda, e"
	para "non voglio"
	line "scoprirlo."
	done

.after_defeating_gym_text
	ctxt "Fiuu! Che incontro"
	line "elettrizzante!"
	para "Sono ancora tutto"
	line "scosso!"
	done

JaeruGym_Trainer_1:
	trainer EVENT_JAERU_GYM_TRAINER_1, GENTLEMAN, 2, .before_battle_text, .battle_won_text

	ctxt "Mi pagano più di"
	line "te, ahahah!"
	done

.before_battle_text
	ctxt "Sono in pausa."
	line "Vai pure!"
	done

.battle_won_text
	ctxt "Questo me lo"
	line "pagano come"
	cont "straordinario!"
	done

JaeruGym_Trainer_2:
	trainer EVENT_JAERU_GYM_TRAINER_2, COOLTRAINERM, 6, .before_battle_text, .battle_won_text

	ctxt "Il capo non ne"
	line "sarà contento!"
	done

.before_battle_text
	ctxt "Il capo non"
	line "riceve, al"
	cont "momento."

	para "Vattene!"
	done

.battle_won_text
	text "E va bene!"
	done

JaeruGym_Trainer_3:
	trainer EVENT_JAERU_GYM_TRAINER_3, SUPER_NERD, 8, .before_battle_text, .battle_won_text

	ctxt "Le lotte con me"
	line "ora sono"
	cont "facoltative."

	para "Regole del"
	line "sindacato."
	done

.before_battle_text
	ctxt "Tu non lavori"
	line "qui!"

	para "Sparisci!"
	done

.battle_won_text
	ctxt "Troppi"
	line "straordinari!"
	done

JaeruGymLeader:
	faceplayer
	checkflag ENGINE_SPARKYBADGE
	sif true
		jumptext .already_defeated_text
	showtext .introduction_text
	winlosstext .battle_won_text, 0
	loadtrainer SPARKY, 1
	startbattle
	reloadmapafterbattle
	opentext
	writetext .get_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	playmusic MUSIC_JOHTO_GYM
	waitsfx
	setflag ENGINE_SPARKYBADGE
	jumptext .after_badge_text

.introduction_text
	ctxt "Che vuoi? Sto"
	line "lavorando per"
	para "esternalizzare il"
	line "mio personale."

	para "Non dirglielo,"
	line "ti prego."

	para "Oh, una lotta?"

	para "E va bene."
	sdone

.battle_won_text
	ctxt "E va bene, la"
	line "Medaglia Scintilla"
	para "è tua; ora fammi"
	line "tornare al lavoro."
	done

.get_badge_text
	ctxt "<PLAYER> ottiene"
	line "la Medaglia"
	cont "Scintilla!"
	done

.after_badge_text
	ctxt "Questa Medaglia"
	line "alza la Velocità"
	cont "dei tuoi #mon."

	para "Usala per andare"
	line "via di qui."
	done

.already_defeated_text
	ctxt "Che c'è?"

	para "Ho da fare!"
	done

JaeruGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $11, $4, 3, JAERU_CITY
	warp_def $11, $5, 3, JAERU_CITY

.CoordEvents
	db 0

.BGEvents
	db 5
	signpost 11, 9, SIGNPOST_TEXT, JaeruGymTrash
	signpost 9, 3, SIGNPOST_TEXT, JaeruGymTrash
	signpost 0, 9, SIGNPOST_TEXT, JaeruGymTrash
	signpost 15, 3, SIGNPOST_TEXT, JaeruGymStatue
	signpost 15, 6, SIGNPOST_TEXT, JaeruGymStatue

.ObjectEvents
	db 5
	person_event SPRITE_SPARKY, 2, 0, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, JaeruGymLeader, -1
	person_event SPRITE_GENTLEMAN, 10, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, JaeruGym_Trainer_1, -1
	person_event SPRITE_COOLTRAINER_M, 7, 2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, JaeruGym_Trainer_2, -1
	person_event SPRITE_SUPER_NERD, 11, 4, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 4, JaeruGym_Trainer_3, -1
	person_event SPRITE_GYM_GUY, 15, 7, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_SCRIPT, 1, JaeruGymGuide, -1
