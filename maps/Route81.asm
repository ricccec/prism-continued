Route81_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 2
	dbw MAPCALLBACK_NEWMAP, .set_fly_flag
	dbw MAPCALLBACK_TILES, Route81Bridge

.set_fly_flag
	setflag ENGINE_FLYPOINT_ROUTE_81
	return

Route81Bridge:
	checkevent EVENT_BUILT_BRIDGE
	sif false
		return_if_callback_else_end
	changeblock 6, 12, $f
	changeblock 8, 12, $f
	changeblock 6, 14, $f
	changeblock 8, 14, $f
	return_if_callback_else_end

Route81DirectionsSign:
	ctxt "<UP> Moli di Acania"
	next "<LEFT> Parco"
	nl   "  Provinciale"
	next "<RIGHT> Percorso 80"
	done

Route81IslandSign:
	signpostheader 7
	done

Route81_Trainer_1:
	trainer EVENT_ROUTE_81_TRAINER_1, BIRD_KEEPER, 4, .before_battle_text, .battle_won_text

	ctxt "I lavori del ponte"
	line "non sono ancora"
	cont "finiti<...>"

	para "Per fortuna i miei"
	line "#mon mi fanno"
	cont "attraversare."
	done

.before_battle_text
	ctxt "I miei #mon"
	line "uccello mi portano"
	cont "di là in volo!"
	done

.battle_won_text
	ctxt "Ma non possono"
	line "farmi vincere le"
	cont "lotte, pare."
	done

Route81_Trainer_2:
	trainer EVENT_ROUTE_81_TRAINER_2, BLACKBELT_T, 6, .before_battle_text, .battle_won_text

	ctxt "Ho scavato questo"
	line "sentiero a mani"
	cont "nude."

	para "Il mio idolo ne"
	line "sarà colpito, no?!"
	done

.before_battle_text
	ctxt "HAAAAAAAAAAAAAAAAA"
	line "AAAAAAAAAAAAAAAAA!"

	para "<...>"

	para "Mi alleno per"
	line "diventare allievo"
	cont "di Andre!"
	done

.battle_won_text
	text "COSA?"
	done

Route81_Trainer_3:
	trainer EVENT_ROUTE_81_TRAINER_3, PICNICKER, 5, .before_battle_text, .battle_won_text

	ctxt "Se trovi la MN03,"
	line "Surf, potrai"
	para "cavalcare il tuo"
	line "#mon mentre"
	para "nuota per il"
	line "mare!"
	done

.before_battle_text
	ctxt "A nord arriveresti"
	line "dritto ad Acania,"
	para "se il ponte non"
	line "fosse rotto."
	done

.battle_won_text
	ctxt "Che batosta!"
	done

Route81_Trainer_4:
	trainer EVENT_ROUTE_81_TRAINER_4, PICNICKER, 7, .before_battle_text, .battle_won_text

	ctxt "I lavori di quel"
	line "Centro #mon"
	cont "hanno spaventato"
	para "i miei poveri"
	line "#mon."
	done

.before_battle_text
	ctxt "Era il mio posto"
	line "preferito per i"
	para "picnic, finché non"
	line "hanno fatto quello"
	cont "stupido Centro<...>"
	done

.battle_won_text
	ctxt "Beh, erano"
	line "intimiditi."
	done

Route81_Trainer_5:
	trainer EVENT_ROUTE_81_TRAINER_5, SUPER_NERD, 3, .before_battle_text, .battle_won_text

	ctxt "Mi servirebbe"
	line "l'aiuto di gente"
	cont "più sveglia di me."
	done

.before_battle_text
	ctxt "Pare ci siano"
	line "scienziati che"
	para "vogliono poten-"
	line "ziare le doti dei"
	cont "#mon."

	para "Che forte."
	done

.battle_won_text
	ctxt "Davvero?!"
	done

Route81DoubleTeamTMDude:
	faceplayer
	opentext
	checkevent EVENT_ROUTE_81_TM32
	sif true
		jumptext .after_TM_given_text
	writetext .give_TM_text
	givetm TM_DOUBLE_TEAM + RECEIVED_TM
	sif true
		setevent EVENT_ROUTE_81_TM32
	closetextend

.give_TM_text
	ctxt "Credevo che con"
	line "questa mossa i"
	para "miei #mon"
	line "facessero squadra:"
	cont "mi sbagliavo!"

	para "Tieni, prendila!"
	sdone

.after_TM_given_text
	ctxt "La MT32 è"
	line "Doppioteam."

	para "Non farti ingan-"
	line "nare dal nome:"
	para "aumenta solo"
	line "l'elusione."
	done

Route81MegaphoneGirl:
	faceplayer
	opentext
	checkevent EVENT_ROUTE_81_MEGAPHONE
	sif true
		jumptext .after_megaphone_given_text
	writetext .give_megaphone_text
	verbosegiveitem MEGAPHONE, 1
	waitbutton
	sif false
		jumptext .no_room_text
	setevent EVENT_ROUTE_81_MEGAPHONE
	closetextend

.give_megaphone_text
	ctxt "EHI, TU!"

	para "NON È CHE PER"
	line "CASO TI VA DI"
	para "LIBERARMI DI"
	line "QUESTO MEGAFONO,"
	cont "VERO?"
	sdone

.after_megaphone_given_text
	ctxt "Scusa se ti ho"
	line "rotto i timpani."

	para "Immagino che un"
	line "#mon di tipo"
	para "Suono col Megafono"
	line "possa far ancora"
	cont "più male."
	done

.no_room_text
	ctxt "NIENTE SPAZIO?"

	para "ALLORA IL RUMORE"
	line "NON TI DISPIACE,"
	cont "DIREI."
	done

Route81BridgeBuilder:
	faceplayer
	opentext
	checkevent EVENT_NOBU_EXPLAINS_PROTECTORS
	sif false
		jumptext .before_nobu_text
	checkevent EVENT_BUILT_BRIDGE
	sif true
		jumptext .bridge_built_text
	checkitem BRICK_PIECE
	sif false
		jumptext .introduction_text
	writetext .got_bricks_text
	yesorno
	sif false
		jumptext .refused_text
	takeitem BRICK_PIECE, 20
	sif false
		jumptext .not_enough_bricks_text
	setevent EVENT_BUILT_BRIDGE
	writetext .enough_bricks_text
	special ClearBGPalettes
	special Special_BattleTowerFade
	playwaitsfx SFX_GRASS_RUSTLE
	playwaitsfx SFX_VICEGRIP
	playwaitsfx SFX_DOUBLE_KICK
	playwaitsfx SFX_DOUBLESLAP
	playwaitsfx SFX_STOMP
	scall Route81Bridge
	reloadmap
	special FadeInPalettes
	jumptext .after_building_bridge_text

.introduction_text
	ctxt "OK, quindi<...>"
	line "Lance è tuo padre"
	para "e devi salire di"
	line "là per fermare"
	para "#mon impazziti"
	line "che rischiano di"
	cont "distruggere Naljo?"

	para "Uhm, OK."
	line "Mi torna."

	para "Mi servono 20"
	line "Pezzomattone per"
	para "puntellare il"
	line "molo da sotto:"
	cont "sennò si rompe."

	para "C'è un Market che"
	line "li vende<...>"

	para "Però non so bene"
	line "dove<...>"
	done

.before_nobu_text
	ctxt "Dovrei finire di"
	line "costruire questo"
	cont "ponte<...>"

	para "Ma sono troppo"
	line "stanco per farlo."

	para "Dammi una buona"
	line "ragione per cui"
	para "questo ponte va"
	line "costruito subito."
	done

.bridge_built_text
	ctxt "Il ponte è fatto;"
	line "ora smettila di"
	cont "disturbarmi."
	done

.got_bricks_text
	ctxt "Quindi hai dei"
	line "mattoni?"

	para "Me li dai, così"
	line "costruisco il"
	cont "ponte?"
	done

.enough_bricks_text
	ctxt "Bene, al lavoro!"
	prompt

.after_building_bridge_text
	ctxt "Che tonificante!"

	para "Ecco fatto"
	line "l'allenamento"
	cont "della settimana."

	para "Ho finito, ciao."
	done

.refused_text
	ctxt "Allora non farmi"
	line "perdere tempo."
	done

.not_enough_bricks_text
	ctxt "Me ne servono"
	line "VENTI."

	para "Te lo compito"
	line "lettera per"
	cont "lettera."

	para "V<...>"

	para "E<...>"

	para "N<...>"

	para "Non metterti le"
	line "mani in faccia"
	cont "mentre ti parlo!"
	done

Route81_MapEventHeader:: db 0, 0

.Warps: db 7
	warp_def 9, 7, 3, ROUTE_81_NORTHGATE
	warp_def 58, 4, 3, PROVINCIAL_PARK_GATE
	warp_def 58, 13, 1, ROUTE_81_EASTGATE
	warp_def 59, 4, 4, PROVINCIAL_PARK_GATE
	warp_def 59, 13, 2, ROUTE_81_EASTGATE
	warp_def 47, 6, 1, ROUTE_81_POKECENTER
	warp_def 43, 17, 1, ROUTE_81_GOODROD

.CoordEvents: db 0

.BGEvents: db 2
	signpost 56, 8, SIGNPOST_LOAD, Route81DirectionsSign
	signpost 22, 10, SIGNPOST_LOAD, Route81IslandSign

.ObjectEvents: db 9
	person_event SPRITE_BIRDKEEPER, 22, 6, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route81_Trainer_1, -1
	person_event SPRITE_BLACK_BELT, 28, 7, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route81_Trainer_2, -1
	person_event SPRITE_PICNICKER, 37, 10, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, Route81_Trainer_3, -1
	person_event SPRITE_PICNICKER, 43, 3, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 3, Route81_Trainer_4, -1
	person_event SPRITE_SUPER_NERD, 49, 12, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 4, Route81_Trainer_5, -1
	person_event SPRITE_BIRDKEEPER, 29, 13, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, Route81DoubleTeamTMDude, -1
	person_event SPRITE_FRUIT_TREE, 34, 16, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_FRUITTREE, 0, CHESTO_TREE_1, -1
	person_event SPRITE_GUITARISTF, 11, 9, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, Route81MegaphoneGirl, -1
	person_event SPRITE_BLACK_BELT, 16, 8, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, Route81BridgeBuilder, -1
