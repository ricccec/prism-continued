TrainerHouse_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

TrainerHouse_Trainer_1:
	trainer EVENT_TRAINER_HOUSE_TRAINER_1, SUPER_NERD, 2, .before_battle_text, .battle_won_text

	ctxt "A quanto pare non"
	line "siamo amici!"
	done

.before_battle_text
	ctxt "Vengo sempre qui"
	line "ad allenarmi con"
	cont "gli amici #mon."
	done

.battle_won_text
	text "<...>Grunf<...>"
	done

TrainerHouse_Trainer_2:
	trainer EVENT_TRAINER_HOUSE_TRAINER_2, SUPER_NERD, 1, .before_battle_text, .battle_won_text

	ctxt "Conosco i tipi"
	line "dei miei #mon."
	done

.before_battle_text
	ctxt "Avere più #mon"
	line "aiuta contro i"
	cont "tipi più diversi."

	para "Alla fine non hai"
	line "più vere debolezze"
	cont "di tipo!"
	done

.battle_won_text
	ctxt "Ahi, ahi, ahi!"
	done

TrainerHouse_Trainer_3:
	trainer EVENT_TRAINER_HOUSE_TRAINER_3, POKEMANIAC, 2, .before_battle_text, .battle_won_text

	ctxt "Uffa, non te ne"
	line "vantare!"
	done

.before_battle_text
	ctxt "Che c'è?"
	done

.battle_won_text
	ctxt "Aaaahhh!"
	done

TrainerHouse_Trainer_4:
	trainer EVENT_TRAINER_HOUSE_TRAINER_4, POKEMANIAC, 1, .before_battle_text, .battle_won_text

	ctxt "Stavolta lo"
	line "spavento me lo"
	cont "sono preso io."
	done

.before_battle_text
	ctxt "Ah!"

	para "Ti ho spaventato,"
	line "vero?"
	done

.battle_won_text
	ctxt "Gaah! Ho perso!"
	line "Che rabbia!"
	done

TrainerHouseBoss:
	checkevent EVENT_RYU_GOT_CYNDAQUIL
	sif true
		jumptextfaceplayer .after_giving_cyndaquil
	faceplayer
	opentext
	checkevent EVENT_RYU_BEATEN
	sif false, then
		writetext .before_battle_text
		closetext
		winlosstext .battle_won_text, 0
		loadtrainer BLACKBELT_T, 1
		startbattle
		reloadmapafterbattle
		setevent EVENT_RYU_BEATEN
		opentext
	sendif
	writetext .after_battle_text
	buttonsound
	waitsfx
	checkcode VAR_PARTYCOUNT
	sif =, 6
		jumptextfaceplayer .party_full_text
	writetext .got_cyndaquil_text
	playwaitsfx SFX_CAUGHT_MON
	givepoke CYNDAQUIL, 10, ORAN_BERRY, 0
	setevent EVENT_RYU_GOT_CYNDAQUIL
	jumptext .after_giving_cyndaquil

.after_giving_cyndaquil
	ctxt "Cyndaquil è un"
	line "raro tipo Fuoco."

	para "Sono felice che"
	line "ora sia tuo, ma"
	para "sto finendo i"
	line "#mon da dare"
	cont "agli sfidanti."

	para "Perdo sempre!"
	done

.before_battle_text
	ctxt "Salve. Io premio"
	line "gli Allenatori"
	cont "di talento."

	para "Hai la stoffa?"
	line "Allora<...>"

	para "Dimostralo!"
	sdone

.battle_won_text
	ctxt "Waaaarggh!"
	line "Mi hai battuto!"
	done

.after_battle_text
	ctxt "Congratulazioni,"
	line "questo premio è"
	cont "tutto tuo."

	para "Ho trovato questo"
	line "#mon, e gli"
	para "serve un giovane"
	line "Allenatore come"
	cont "te!"
	done

.got_cyndaquil_text
	ctxt "<PLAYER> ottiene"
	line "Cyndaquil!"
	done

.party_full_text
	ctxt "Non hai posto"
	line "in squadra!"

	para "Torna quando"
	line "avrai spazio e"
	para "ti darò il tuo"
	line "premio."
	done

TrainerHouse_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 8
	warp_def $7, $3, 9, OXALIS_CITY
	warp_def $e, $1, 2, TRAINER_HOUSE_B1F
	warp_def $0, $4, 1, TRAINER_HOUSE_B1F
	warp_def $e, $7, 3, TRAINER_HOUSE_B1F
	warp_def $2d, $4, 8, OXALIS_CITY
	warp_def $7, $4, 9, OXALIS_CITY
	warp_def $26, $4, 4, TRAINER_HOUSE_B1F
	warp_def $2d, $3, 8, OXALIS_CITY

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 5
	person_event SPRITE_SUPER_NERD, 29, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 5, TrainerHouse_Trainer_1, -1
	person_event SPRITE_SUPER_NERD, 27, 1, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 5, TrainerHouse_Trainer_2, -1
	person_event SPRITE_POKEMANIAC, 25, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 5, TrainerHouse_Trainer_3, -1
	person_event SPRITE_POKEMANIAC, 23, 1, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 5, TrainerHouse_Trainer_4, -1
	person_event SPRITE_BLACK_BELT, 31, 4, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, TrainerHouseBoss, -1
