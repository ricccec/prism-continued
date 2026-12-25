OwsauriGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

OwsauriGymSign:
	ctxt "Palestra Owsauri"
	line "Capo: Lily"
	done

OwsauriGymGuide:
	ctxt "Fa abbastanza"
	line "freddo, eh?"

	para "Lily adora i suoi"
	line "#mon Ghiaccio:"
	para "porta qualcosa di"
	line "caldo e la sua"
	para "squadra si"
	line "scioglierà!"
	done

OwsauriGym_Trainer_1:
	trainer EVENT_OWSAURI_GYM_TRAINER_1, BOARDER, 6, .before_battle_text, .battle_won_text

	ctxt "Anche con due"
	line "giacche addosso"
	para "ho ancora i"
	line "brividi."

	para "Ai #mon però"
	line "deve piacere."
	done

.before_battle_text
	ctxt "Ehi, che fretta"
	line "c'è?"

	para "Rilassati e"
	line "lotta, ok?"
	done

.battle_won_text
	ctxt "Forse era troppo"
	line "freddo."
	done

OwsauriGym_Trainer_2:
	trainer EVENT_OWSAURI_GYM_TRAINER_2, BOARDER, 4, .before_battle_text, .battle_won_text

	ctxt "Anche questi"
	line "#mon li ho"
	cont "catturati lassù!"
	done

.before_battle_text
	ctxt "Le piste in cima"
	line "al Clathrite sono"
	cont "una bomba, bello!"
	done

.battle_won_text
	ctxt "Uooooaaaaa!"
	done

OwsauriGym_Trainer_3:
	trainer EVENT_OWSAURI_GYM_TRAINER_3, BOARDER, 5, .before_battle_text, .battle_won_text

	ctxt "Lo sapevi che"
	line "Lily faceva la DJ"
	para "laggiù a"
	line "Lavandonia?"
	done

.before_battle_text
	ctxt "Lily è uno schian-"
	line "to: conquisterò"
	cont "il suo cuore!"
	done

.battle_won_text
	ctxt "Le piacciono i"
	line "bravi Allenatori:"
	cont "non mollerò!"
	done

OwsauriGymLeader:
	faceplayer
	opentext
	checkflag ENGINE_HAILBADGE
	sif true
		jumptext .already_battled_text
	writetext .introduction_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer LILY, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	playmusic MUSIC_JOHTO_GYM
	writetext .before_giving_TM_text
	givetm TM_FREEZE_BURN + RECEIVED_TM
	setflag ENGINE_HAILBADGE
	jumptext .after_giving_TM_text

.already_battled_text
	ctxt "Magari quando la"
	line "Radiotorre di"
	para "Fiordoropoli sarà"
	line "riparata, potrei"
	cont "fare la DJ lì?"

	para "Adoro vivere qui,"
	line "e Fiordoropoli è"
	para "molto più vicina"
	line "di Lavandonia."
	done

.introduction_text
	ctxt "Ciao! Sei qui per"
	line "sfidarmi?"

	para "Ottimo!"

	para "Ho sempre amato i"
	line "#mon Ghiaccio"
	para "e anche i mesi"
	line "invernali!"

	para "Mi sono trasferita"
	line "qui da Kanto"
	para "quando serviva un"
	line "Capopalestra!"

	para "Ecco la mia squa-"
	line "dra, all'attacco!"
	sdone

.battle_won_text
	ctxt "Sono triste e"
	line "felice allo"
	cont "stesso tempo."

	para "Grazie alla nostra"
	line "lotta ora so come"
	para "migliorare come"
	line "Capopalestra!"

	para "Ecco la mia"
	line "Medaglia!"
	done

.got_badge_text
	ctxt "<PLAYER> riceve"
	line "la Medaglia"
	cont "Grandine."
	done

.before_giving_TM_text
	ctxt "Prendi anche"
	line "questa MT"
	cont "speciale."
	sdone

.after_giving_TM_text
	ctxt "È una mossa spe-"
	line "ciale chiamata"
	cont "Gelustione!"

	para "È una mossa di"
	line "Ghiaccio che può"
	para "congelare oppure"
	line "scottare!"
	done

OwsauriGym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $13, $4, 4, OWSAURI_CITY
	warp_def $13, $5, 4, OWSAURI_CITY

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 17, 2, SIGNPOST_TEXT, OwsauriGymSign
	signpost 17, 7, SIGNPOST_TEXT, OwsauriGymSign

	;people-events
	db 5
	person_event SPRITE_LILY, 4, 3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, OwsauriGymLeader, -1
	person_event SPRITE_BOARDER, 4, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, OwsauriGym_Trainer_1, -1
	person_event SPRITE_BOARDER, 8, 0, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, OwsauriGym_Trainer_2, -1
	person_event SPRITE_BOARDER, 7, 9, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, OwsauriGym_Trainer_3, -1
	person_event SPRITE_GYM_GUY, 17, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, OwsauriGymGuide, -1
