MersonGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MersonGymSign:
	ctxt "Palestra #mon"
	line "di Merson City"
	done

MersonGymGuide:
	ctxt "Karpman è un gran"
	line "fan dei #mon"
	cont "d'Acqua."

	para "A Naljo hai"
	line "sfidato una"
	para "Capopalestra"
	line "d'Acqua odiosa?"

	para "Wow, non per"
	line "sparlare, ma"
	para "sembra proprio"
	line "tremenda."
	done

MersonGymTrainer:
	trainer EVENT_MERSON_GYM_TRAINER_1, CAMPER, 2, .before_battle_text, .battle_won_text

	ctxt "Pensavo di avere"
	line "una possibilità"
	cont "contro di te!"

	para "Forse sono troppo"
	line "ottimista."
	done

.before_battle_text
	ctxt "Alt! Fermati lì!"
	done

.battle_won_text
	ctxt "Io queste lotte"
	line "dovrei vincerle<...>"
	done

MersonGymLeader:
	faceplayer
	opentext
	checkflag ENGINE_MARINEBADGE
	sif true
		jumptext .already_won_text
	writetext .introduction_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer KARPMAN, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	setflag ENGINE_MARINEBADGE
	playmusic MUSIC_JOHTO_GYM
	writetext .before_TM_text
	givetm TM_STORM_FRONT + RECEIVED_TM
	jumptext .after_TM_text

.already_won_text
	ctxt "Mi hai colpito."

	para "Continua a vincere"
	line "le Medaglie di"
	cont "Rijon."
	done

.introduction_text
	ctxt "Sono Karpman."

	para "Alleno solo"
	line "#mon di tipo"
	cont "Acqua!"

	para "Il Fuoco non può"
	line "nulla contro i"
	para "miei possenti"
	line "attacchi d'Acqua!"

	para "Non hai l'aria"
	line "spaventata<...>"

	para "Ma che hai?"

	para "Vabbè, fa lo"
	line "stesso."

	para "Che la lotta"
	line "abbia inizio!"
	sdone

.battle_won_text
	ctxt "Mi sa che devo"
	line "rispettare la tua"
	cont "autorità!"

	para "Prendi pure la"
	line "Medaglia Marina."
	done

.received_badge_text
	ctxt "<PLAYER> riceve la"
	line "Medaglia Marina."
	done

.before_TM_text
	ctxt "La Medaglia Marina"
	line "renderà i tuoi"
	para "#mon ancora"
	line "più forti!"

	para "E prendi anche"
	line "questo regalo."
	sdone

.after_TM_text
	ctxt "Tempesta infligge"
	line "danni e scatena"
	cont "la pioggia."

	para "È l'ideale per i"
	line "#mon d'Acqua."
	done

MersonGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $d, $4, 3, MERSON_CITY
	warp_def $d, $5, 3, MERSON_CITY

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 11, 0, SIGNPOST_TEXT, MersonGymSign

.ObjectEvents
	db 3
	person_event SPRITE_KARPMAN, 2, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, MersonGymLeader, -1
	person_event SPRITE_CAMPER, 8, 2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 3, MersonGymTrainer, -1
	person_event SPRITE_GYM_GUY, 11, 7, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 1, MersonGymGuide, -1
