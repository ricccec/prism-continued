SaffronGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaffronGymSign:
	ctxt "Palestra di"
	line "Zafferanopoli"

	para "Capopalestra:"
	line "Sabrina"
	done

SaffronGymGuide:
	ctxt "Ehi, sfidante!"

	para "Sabrina è la più"
	line "forte Capopalestra"
	cont "di Kanto!"

	para "Ha rifiutato molti"
	line "inviti dei"
	cont "Superquattro."

	para "C'è chi dice che i"
	line "suoi poteri"
	para "psichici valgano"
	line "quelli del"
	para "Campione della"
	line "Lega!"

	para "Non abbassare la"
	line "guardia nemmeno"
	cont "per un istante!"
	done

SaffronGym_Trainer_1:
	trainer EVENT_SAFFRON_GYM_TRAINER_1, PSYCHIC_T, 6, .before_battle_text, .battle_won_text

	ctxt "Il sistema di"
	line "teletrasporto"
	para "della Palestra è"
	line "cambiato da poco."

	para "Serve un animo"
	line "risoluto per"
	para "arrivare a"
	line "Sabrina!"
	done

.before_battle_text
	ctxt "Il tuo animo ti"
	line "guiderà in questo"
	cont "labirinto?"
	done

.battle_won_text
	ctxt "Che animo forte!"
	done

SaffronGym_Trainer_2:
	trainer EVENT_SAFFRON_GYM_TRAINER_2, MEDIUM, 6, .before_battle_text, .battle_won_text

	ctxt "Hai un lungo"
	line "cammino alle"
	para "spalle, mio"
	line "giovane virgulto."

	para "La tua ascesa"
	line "toccerà mai la"
	cont "vetta?"
	done

.before_battle_text
	ctxt "Il potere di tutti"
	line "quelli che hai"
	para "battuto scorre"
	line "dentro di me!"
	done

.battle_won_text
	ctxt "Troppo!"
	line "Davvero troppo!"
	done

SaffronGym_Trainer_3:
	trainer EVENT_SAFFRON_GYM_TRAINER_3, MEDIUM, 7, .before_battle_text, .battle_won_text

	ctxt "Appena diventata"
	line "Capopalestra,"
	para "Sabrina era una"
	line "vera regina di"
	cont "ghiaccio!"

	para "Eppure la collega"
	line "di Azzurropoli,"
	para "Erika, fece"
	line "subito amicizia"
	cont "con lei."

	para "Sospetto che negli"
	line "anni l'indole"
	para "compassionevole di"
	line "Erika le si sia"
	cont "attaccata."

	para "Forse è per questo"
	line "che rifiuta di"
	para "lasciare"
	line "Zafferanopoli<...>"
	cont "Fufufufu<...>"
	done

.before_battle_text
	ctxt "Fufufufu<...> So"
	line "leggere cosa cela"
	cont "il tuo animo<...>"
	done

.battle_won_text
	ctxt "Che tempra!"
	done

SaffronGym_Trainer_4:
	trainer EVENT_SAFFRON_GYM_TRAINER_4, PSYCHIC_T, 7, .before_battle_text, .battle_won_text

	ctxt "Koichi era il"
	line "Capopalestra di"
	para "Zafferanopoli, poi"
	line "più di dieci anni"
	para "fa perse il titolo"
	line "contro Sabrina."

	para "Dopo aver detto no"
	line "a molti inviti dei"
	para "Superquattro,"
	line "Sabrina disse alla"
	para "Lega di scegliere"
	line "Koichi al posto"
	cont "suo."

	para "Più tardi lui"
	line "ricevette un"
	para "invito e accettò"
	line "al volo, ignaro"
	para "del perché fosse"
	line "stato scelto."
	done

.before_battle_text
	ctxt "Conosci Koichi, il"
	line "Maestro di Karate?"
	done

.battle_won_text
	ctxt "Sconfitta"
	line "bruciante<...>"
	done


SaffronGymSabrina:
	opentext
	checkflag ENGINE_MARSHBADGE
	sif true
		jumptextfaceplayer .already_battled_text
	faceplayer
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer SABRINA, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	faceplayer
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	writetext .before_giving_TM_text
	givetm TM_SAFEGUARD + RECEIVED_TM
	setflag ENGINE_MARSHBADGE
	jumptext .after_giving_TM_text

.already_battled_text
	ctxt "Mio malgrado, sono"
	line "nota come una dei"
	para "migliori di"
	line "Kanto."

	para "Forse dovrai"
	line "cercare sfide"
	cont "altrove."

	para "L'amore fra te e i"
	line "tuoi #mon ha"
	para "travolto il mio"
	line "potere psichico."

	para "Il potere"
	line "dell'amore<...>"
	para "Forse è il potere"
	line "psichico più"
	cont "forte<...>"
	done

.before_battle_text
	ctxt "Tu<...> Attendevo il"
	line "tuo arrivo."

	para "L'avevo previsto"
	line "anni fa."

	para "Da Capopalestra,"
	line "il mio dovere è"
	para "spingere gli"
	line "sfidanti a dare"
	cont "prova di sé."

	para "So quanta strada"
	line "hai fatto."

	para "Visto che lo"
	line "desideri, ti"
	para "mostrerò tutta la"
	line "portata dei miei"
	para "poteri psichici!"
	sdone

.battle_won_text
	ctxt "Conoscevo già"
	line "questo potere."

	para "Questa lotta è"
	line "stata un esame per"
	para "me quanto lo era"
	line "per te."

	para "Hai vinto la"
	line "Medaglia Palude."
	done

.received_badge_text
	ctxt "<PLAYER> riceve la"
	line "Medaglia Palude."
	done

.before_giving_TM_text
	ctxt "Accetta anche"
	line "questo dono."
	sdone

.after_giving_TM_text
	ctxt "Questa MT è"
	line "Salvaguardia."

	para "Questa mossa"
	line "protegge la tua"
	para "squadra dai"
	line "problemi di stato"
	para "comuni per cinque"
	line "turni."
	done

SaffronGym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 32
	warp_def $5, $1, 2, SAFFRON_GYM
	warp_def $b, $1, 3, SAFFRON_GYM
	warp_def $11, $5, 4, SAFFRON_GYM
	warp_def $f, $b, 5, SAFFRON_GYM ;A
	warp_def $5, $9, 6, SAFFRON_GYM
	warp_def $5, $13, 7, SAFFRON_GYM
	warp_def $9, $1, 8, SAFFRON_GYM
	warp_def $b, $f, 9, SAFFRON_GYM
	warp_def $3, $f, 10, SAFFRON_GYM
	warp_def $f, $5, 11, SAFFRON_GYM
	warp_def $3, $9, 12, SAFFRON_GYM
	warp_def $5, $b, 13, SAFFRON_GYM
	warp_def $b, $5, 14, SAFFRON_GYM
	warp_def $11, $f, 15, SAFFRON_GYM
	warp_def $11, $13, 16, SAFFRON_GYM
	warp_def $3, $13, 17, SAFFRON_GYM
	warp_def $5, $f, 18, SAFFRON_GYM
	warp_def $f, $13, 19, SAFFRON_GYM
	warp_def $9, $b, 4, SAFFRON_GYM ;to A

	warp_def $3, $1, 21, SAFFRON_GYM ;B
	warp_def $9, $f, 22, SAFFRON_GYM
	warp_def $9, $5, 23, SAFFRON_GYM
	warp_def $11, $1, 20, SAFFRON_GYM ;to B

	warp_def $3, $b, 25, SAFFRON_GYM ;C
	warp_def $9, $13, 26, SAFFRON_GYM
	warp_def $b, $13, 24, SAFFRON_GYM ;to C

	warp_def $5, $5, 28, SAFFRON_GYM
	warp_def $f, $f, 29, SAFFRON_GYM
	warp_def $3, $5, 30, SAFFRON_GYM
	warp_def $f, $1, 31, SAFFRON_GYM ;to D

	warp_def $11, $8, 2, SAFFRON_CITY ;D
	warp_def $11, $9, 2, SAFFRON_CITY

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 15, 8, SIGNPOST_TEXT, SaffronGymSign

	;people-events
	db 6
	person_event SPRITE_PSYCHIC, 4, 10, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, SaffronGym_Trainer_1, -1
	person_event SPRITE_GRANNY, 10, 3, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 2, SaffronGym_Trainer_2, -1
	person_event SPRITE_GRANNY, 10, 17, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 2, SaffronGym_Trainer_3, -1
	person_event SPRITE_PSYCHIC, 16, 17, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, SaffronGym_Trainer_4, -1
	person_event SPRITE_SABRINA, 8, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SaffronGymSabrina, -1
	person_event SPRITE_GYM_GUY, 14, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SaffronGymGuide, -1
