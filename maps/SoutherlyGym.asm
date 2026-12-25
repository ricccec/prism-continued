SoutherlyGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SoutherlyGymSign:
	ctxt "Palestra di"
	line "Southerly"

	para "Capopalestra:"
	line "Ernest"
	done

SoutherlyGymFlame:
	ctxt "Questa fiamma"
	line "scotta davvero."

	para "Attraversarla non"
	line "sarebbe saggio."
	done

SoutherlyGymGuide:
	checkflag ENGINE_BLAZEBADGE
	sif false
		jumptextfaceplayer .before_getting_badge_text
	jumptextfaceplayer .after_getting_badge_text

.after_getting_badge_text
	ctxt "Vieni da Naljo,"
	line "eh?"

	para "Quella regione è"
	line "davvero nei guai"
	para "come dicono"
	line "tutti?"
	done

.before_getting_badge_text
	ctxt "Uff, fa caldo qui"
	line "dentro, eh?"

	para "Se non si fosse"
	line "capito, Ernest"
	para "usa #mon di"
	line "tipo Fuoco!"

	para "Usare #mon Erba"
	line "o Coleottero non"
	para "funzionerebbe"
	line "bene qui."
	done

SoutherlyGym_Trainer_1:
	trainer EVENT_SOUTHERLY_GYM_TRAINER_1, HIKER, 12, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	opentext
	checkevent EVENT_SOUTHERLY_GYM_FLAME_2
	sif false, then
		writetext .before_removing_flame_text
		disappear 4
		setevent EVENT_SOUTHERLY_GYM_FLAME_2
	sendif
	jumptext .removed_flame_text

.before_battle_text
	ctxt "Reggi il caldo?"
	done

.battle_won_text
	ctxt "Sei più tenace di"
	line "quanto sembri."
	done

.before_removing_flame_text
	ctxt "Beh, ecco, lascia"
	line "che ti crei una"
	cont "scorciatoia."
	sdone

.removed_flame_text
	ctxt "Così tornare qui"
	line "sarà più facile."
	done

SoutherlyGym_Trainer_2:
	trainer EVENT_SOUTHERLY_GYM_TRAINER_2, FIREBREATHER, 6, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	opentext
	checkevent EVENT_SOUTHERLY_GYM_FLAME_1
	sif false, then
		writetext .before_removing_flame_text
		disappear 3
		setevent EVENT_SOUTHERLY_GYM_FLAME_1
	sendif
	jumptext .removed_flame_text

.before_battle_text
	ctxt "Sono lo scagnozzo"
	line "più forte della"
	cont "Palestra!"

	para "Battimi e ti"
	line "lascerò sfidare"
	cont "Ernest."
	done

.battle_won_text
	ctxt "KO e fuori!"
	done

.before_removing_flame_text
	ctxt "Ti tolgo di mezzo"
	line "il fuoco."
	sdone

.removed_flame_text
	ctxt "Tanto non"
	line "riuscirai a"
	cont "battere Ernest!"
	done

SoutherlyGym_Trainer_3:
	trainer EVENT_SOUTHERLY_GYM_TRAINER_3, CAMPER, 4, .before_battle_text, .battle_won_text

	ctxt "La gente da"
	line "queste parti è"
	para "più cordiale che"
	line "dalle tue parti."
	done

.before_battle_text
	ctxt "Hai mai provato"
	line "ustioni di terzo"
	cont "grado?"
	done

.battle_won_text
	ctxt "Ehi, non serve"
	line "tutta questa"
	cont "ostilità!"
	done

SoutherlyGym_Trainer_4:
	trainer EVENT_SOUTHERLY_GYM_TRAINER_4, FIREBREATHER, 5, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	opentext
	checkevent EVENT_SOUTHERLY_GYM_FLAME_3
	sif false, then
		writetext .before_removing_flame_text
		disappear 5
		setevent EVENT_SOUTHERLY_GYM_FLAME_3
	sendif
	jumptext .removed_flame_text

.before_battle_text
	ctxt "Se mi batti, ti"
	line "aiuto ad arrivare"
	cont "al Capopalestra."
	done

.battle_won_text
	ctxt "Che lotta"
	line "rovente!"
	done

.before_removing_flame_text
	ctxt "Spengo il fuoco"
	line "qui vicino."
	sdone

.removed_flame_text
	ctxt "Buona fortuna per"
	line "le prossime"
	cont "lotte!"
	done

SoutherlyGymLeader:
	faceplayer
	checkflag ENGINE_BLAZEBADGE
	sif true
		jumptext .already_defeated_text
	showtext .introduction_text
	winlosstext .battle_won_text, 0
	loadtrainer ERNEST, ERNEST_GYM
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	playmusic MUSIC_JOHTO_GYM
	writetext .have_a_TM_text
	givetm TM_FIRE_BLAST + RECEIVED_TM
	setflag ENGINE_BLAZEBADGE
	jumptext .after_TM_text

.already_defeated_text
	ctxt "Se cerchi una"
	line "sfida più grande,"
	para "dall'aeroporto"
	line "puoi raggiungere"
	para "un posto con"
	line "Allenatori più"
	cont "forti."

	para "Però ti servirà"
	line "un biglietto"
	cont "speciale."

	para "Quel posto è così"
	line "esclusivo che"
	para "nemmeno io so"
	line "dove sia."
	done

.introduction_text
	ctxt "Ciao, giovane!"

	para "Mi pare di aver"
	line "sentito parlare"
	cont "di te."

	para "Lance è tuo"
	line "padre, vero?"

	para "Beh, io sono il"
	line "Capopalestra di"
	cont "queste parti."

	para "Se mi sconfiggi,"
	line "ti consegnerò la"
	cont "Medaglia Fiamma."

	para "Diamoci dentro!"
	sdone

.battle_won_text
	ctxt "Il fuoco nello"
	line "spirito dei miei"
	para "#mon si è"
	line "ridotto a braci."

	para "Ti meriti davvero"
	line "questa Medaglia!"
	done

.got_badge_text
	ctxt "<PLAYER> ottiene la"
	line "Medaglia Fiamma!"
	done

.have_a_TM_text
	ctxt "Ecco una MT in"
	line "omaggio per te!"
	sdone

.after_TM_text
	ctxt "La MT38 contiene"
	line "Fuocobomba!"

	para "È una mossa Fuoco"
	line "rovente che"
	para "può scottare il"
	line "nemico."

	para "È immensamente"
	line "forte, proprio"
	para "come te e tuo"
	line "padre."
	done

SoutherlyGym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def 19, 8, 5, SOUTHERLY_CITY
	warp_def 19, 9, 5, SOUTHERLY_CITY

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 17, 11, SIGNPOST_TEXT, SoutherlyGymSign
	signpost 17, 6, SIGNPOST_TEXT, SoutherlyGymSign

	;people-events
	db 10
	person_event SPRITE_P0, -3, -3, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, FIRE_RING, EVENT_SOUTHERLY_GYM_ITEM_FIRE_RING
	person_event SPRITE_FIRE, 3, 11, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXT, 0, SoutherlyGymFlame, EVENT_SOUTHERLY_GYM_FLAME_1
	person_event SPRITE_FIRE, 12, 10, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXT, 0, SoutherlyGymFlame, EVENT_SOUTHERLY_GYM_FLAME_2
	person_event SPRITE_FIRE, 8, 7, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXT, 0, SoutherlyGymFlame, EVENT_SOUTHERLY_GYM_FLAME_3
	person_event SPRITE_GYM_GUY, 17, 10, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SoutherlyGymGuide, -1
	person_event SPRITE_FISHER, 13, 13, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 1, SoutherlyGym_Trainer_1, -1
	person_event SPRITE_FISHER, 0, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_TRAINER, 1, SoutherlyGym_Trainer_2, -1
	person_event SPRITE_YOUNGSTER, 6, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, SoutherlyGym_Trainer_3, -1
	person_event SPRITE_FISHER, 4, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_TRAINER, 1, SoutherlyGym_Trainer_4, -1
	person_event SPRITE_COOLTRAINER_M, 0, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, SoutherlyGymLeader, -1
