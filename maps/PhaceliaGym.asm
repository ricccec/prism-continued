PhaceliaGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhaceliaGymGuide:
	ctxt "Andre è il tipo di"
	line "Capopalestra che"
	para "lascia parlare i"
	line "pugni."

	para "Può essere molto"
	line "ostile, quindi"
	para "attenzione quando"
	line "gli parli."
	done

PhaceliaGym_Trainer_1:
	trainer EVENT_PHACELIA_GYM_TRAINER_1, BLACKBELT_T, 3, .before_battle_text, .battle_won_text

	ctxt "Devo prendere più"
	line "sul serio il mio"
	para "programma di"
	line "allenamento!"
	done

.before_battle_text
	ctxt "Servono anni di"
	line "duro allenamento"
	para "anche solo per"
	line "essere considerati"
	para "umili discepoli"
	line "di Andre!"
	done

.battle_won_text
	text "Augh!"
	done

PhaceliaGym_Trainer_2:
	trainer EVENT_PHACELIA_GYM_TRAINER_2, BLACKBELT_T, 4, .before_battle_text, .battle_won_text

	ctxt "Inizierò a"
	line "svegliarmi alle 3"
	para "e ad allenarmi"
	line "fino alle 21!"

	para "Diventerò più"
	line "potente di quanto"
	para "tu possa mai"
	line "immaginare!"
	done

.before_battle_text
	ctxt "Sveglia alle 4, 16"
	line "ore di allenamento"
	para "e solo tre pause"
	line "da 10 minuti."

	para "Giorno dopo"
	line "giorno."

	para "Questa è la vita"
	line "del guerriero."
	done

.battle_won_text
	ctxt "Me ne serve di"
	line "più!"
	done

PhaceliaGym_Trainer_3:
	trainer EVENT_PHACELIA_GYM_TRAINER_3, BLACKBELT_T, 5, .before_battle_text, .battle_won_text

	ctxt "Ti ho sfiancato"
	line "abbastanza. Non"
	para "avrai scampo"
	line "contro Andre!"
	done

.before_battle_text
	ctxt "Sarò pure solo il"
	line "vice, qui<...> Ma"
	cont "non importa."

	para "Tu non vai da"
	line "nessuna parte."
	done

.battle_won_text
	ctxt "Non è giusto!"
	done

PhaceliaGymLeader:
	faceplayer
	opentext
	checkflag ENGINE_MUSCLEBADGE
	sif true
		jumptext .already_defeated_text
	writetext .introduction_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer ANDRE, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	special RestartMapMusic
	setflag ENGINE_MUSCLEBADGE
	writetext .before_giving_TM_text
	givetm TM_DYNAMICPUNCH + RECEIVED_TM
	waitbutton
	jumptext .after_giving_TM_text

.already_defeated_text
	ctxt "Tecnologia e"
	line "civiltà alla fine"
	para "ci tradiranno,"
	line "vedrai."

	para "Quel giorno, la"
	line "mia squadra e i"
	para "nostri #mon sa-"
	line "ranno la forza"
	para "più potente del"
	line "mondo!"
	done

.introduction_text
	ctxt "Ehi, come hai"
	line "fatto ad arrivare"
	cont "fin qui?"

	para "I miei seguaci"
	line "devono allenarsi"
	cont "di più."

	para "Sono Andre."

	para "Questa grotta,"
	line "proprio qui, è"
	cont "casa nostra."

	para "Coi miei #mon"
	line "l'abbiamo scavata"
	para "solo a MANI"
	line "NUDE!"

	para "Quegli operai"
	line "sono patetici:"
	para "si affidano alla"
	line "tecnologia invece"
	para "di rendere il"
	line "proprio corpo una"
	para "macchina da"
	line "guerra indistrut-"
	cont "tibile!"

	para "Pensi che io sia"
	line "pazzo?"

	para "Sta' a vedere!"
	sdone

.battle_won_text
	ctxt "No!"

	para "Sarai pure forte"
	line "ora, ma che farai"
	para "quando la società"
	line "non produrrà più"
	para "nulla con cui"
	line "riempire la"
	cont "Borsa?"

	para "Per ora ti do la"
	line "Medaglia, ma alla"
	para "fine del mondo"
	line "non venire a"
	cont "piangere da me."
	done

.received_badge_text
	ctxt "<PLAYER>"
	line "riceve la Medaglia"
	cont "Muscolo."
	done

.before_giving_TM_text
	ctxt "Devo liberarmi"
	line "delle vili"
	para "scorciatoie"
	line "create dalla"
	cont "tecnologia."

	para "Prendi questa."
	done

.after_giving_TM_text
	ctxt "Questa MT si"
	line "chiama Dinami-"
	cont "pugno."

	para "È una mossa poco"
	line "precisa, ma se"
	para "colpisce, confonde"
	line "il nemico!"

	para "Per te sarà un"
	line "vantaggio, ma per"
	para "me è solo un modo"
	line "per rendere te e"
	para "la tua squadra"
	line "incapaci di cavar-"
	cont "vela da soli."
	done

PhaceliaGym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $f, $f, 2, PHACELIA_CITY
	warp_def $1, $3, 6, MILOS_F1

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 8
	person_event SPRITE_GYM_GUY, 10, 15, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PhaceliaGymGuide, -1
	person_event SPRITE_BLACK_BELT, 14, 11, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, PhaceliaGym_Trainer_1, -1
	person_event SPRITE_BLACK_BELT, 11, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, PhaceliaGym_Trainer_2, -1
	person_event SPRITE_BLACK_BELT, 4, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 2, PhaceliaGym_Trainer_3, -1
	person_event SPRITE_ANDRE, 2, 14, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PhaceliaGymLeader, -1
	person_event SPRITE_ROCK, 5, 16, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_ROCK, 4, 3, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_ROCK, 3, 2, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
