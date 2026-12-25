MoragaGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MoragaGymSign:
	ctxt "Palestra #mon"
	line "di Moraga Town"

	para "Capopalestra: Lois"
	done

MoragaGym_Trainer_1:
	trainer EVENT_MORAGA_GYM_TRAINER_1, TEACHER, 1, .before_battle_text, .battle_won_text

	ctxt "Lois ha una"
	line "gemella, anche lei"
	para "Capopalestra, ma"
	line "vive a Kanto."

	para "Come si chiama?"
	line "Non ricordo<...>"
	cont "Erin, forse?"
	done

.before_battle_text
	ctxt "Sapevi che Lois ha"
	line "una gemella?"
	done

.battle_won_text
	ctxt "Era solo una"
	line "domanda!"
	done

MoragaGym_Trainer_2:
	trainer EVENT_MORAGA_GYM_TRAINER_2, LASS, 8, .before_battle_text, .battle_won_text

	ctxt "Coi nuovi arrivati"
	line "sono molto timida."
	done

.before_battle_text
	ctxt "Non sei"
	line "all'altezza di"
	cont "Lois."
	done

.battle_won_text
	ctxt "O forse sì."
	done

MoragaGym_Trainer_3:
	trainer EVENT_MORAGA_GYM_TRAINER_3, COOLTRAINERM, 5, .before_battle_text, .battle_won_text

	ctxt "Qui non fanno"
	line "entrare un tizio"
	cont "qualsiasi."

	para "Solo i migliori"
	line "si rilassano qui."
	done

.before_battle_text
	ctxt "Sono un tipo alla"
	line "moda e adoro stare"
	cont "con le ragazze!"
	done

.battle_won_text
	ctxt "Josiah,"
	line "perdonami!"
	done

MoragaGym_Trainer_4:
	trainer EVENT_MORAGA_GYM_TRAINER_4, LASS, 7, .before_battle_text, .battle_won_text

	ctxt "Un giorno sarò"
	line "una Capopalestra"
	cont "come lei!"
	done

.before_battle_text
	ctxt "Lois è una vera"
	line "ispirazione!"
	done

.battle_won_text
	ctxt "Ops!"
	done

MoragaGymLeader:
	faceplayer
	opentext
	checkflag ENGINE_SPROUTBADGE
	sif true
		jumptext .after_getting_badge_text
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer LOIS, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	playmusic MUSIC_JOHTO_GYM
	writetext .before_TM_text
	givetm TM_GIGA_DRAIN + RECEIVED_TM
	waitbutton
	setflag ENGINE_SPROUTBADGE
	jumptext .after_TM_text

.after_getting_badge_text
	ctxt "In bocca al lupo"
	line "per le Medaglie"
	cont "di Rijon."
	done

.before_battle_text
	ctxt "Ahhh<...> ciao."

	para "Sono così"
	line "felice<...>"

	para "Il mio giardino ha"
	line "un profumo"
	cont "meraviglioso."

	para "Oh, già, scusa."
	line "Sono Lois, la"
	para "Capopalestra di"
	line "questo posto."

	para "Immagino tu voglia"
	line "lottare?"

	para "Magnifico!"
	sdone

.battle_won_text
	ctxt "Che gioia mi ha"
	line "dato questa lotta!"

	para "Questa Medaglia è"
	line "tutta tua!"
	done

.received_badge_text
	ctxt "<PLAYER> riceve"
	line "la Medaglia"
	cont "Germoglio."
	done

.before_TM_text
	ctxt "Anche questa MT è"
	line "tua di diritto."
	sdone

.after_TM_text
	ctxt "La MT19 è"
	line "Gigassorbim.!"

	para "Il tuo #mon"
	line "recupererà metà"
	para "dei danni che"
	line "infligge al"
	cont "nemico."
	done

MoragaGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $11, $4, 4, MORAGA_TOWN
	warp_def $11, $5, 4, MORAGA_TOWN

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 15, 3, SIGNPOST_TEXT, MoragaGymSign
	signpost 15, 6, SIGNPOST_TEXT, MoragaGymSign

.ObjectEvents
	db 5
	person_event SPRITE_LOIS, 3, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, MoragaGymLeader, -1
	person_event SPRITE_TEACHER, 6, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 2, MoragaGym_Trainer_1, -1
	person_event SPRITE_LASS, 10, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, MoragaGym_Trainer_2, -1
	person_event SPRITE_COOLTRAINER_M, 7, 3, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, MoragaGym_Trainer_3, -1
	person_event SPRITE_LASS, 11, 3, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, MoragaGym_Trainer_4, -1
