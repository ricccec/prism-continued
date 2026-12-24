Route69South_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route69South_DirectionsSign:
	signpostheader 3
	ctxt "Smettetela di ru-"
	next "bare i cartelli."
	nl   ""
	next "<UP> Heath Village"
	next "<DOWN> Cresta Caper"
	done

Route69South_IslandSign:
	signpostheader 6
	done

Route69South_Trainer_1:
	trainer EVENT_ROUTE_69_TRAINER_1, HIKER, 2, .before_battle_text, .battle_won_text

	ctxt "È impossibile"
	line "prevedere ogni"
	cont "singola cosa."
	done

.before_battle_text
	ctxt "Un Allenatore"
	line "dev'essere pronto"
	cont "a tutto."
	done

.battle_won_text
	ctxt "Oh, ho perso!"
	done

Route69South_Trainer_2:
	trainer EVENT_ROUTE_69_TRAINER_2, HIKER, 3, .before_battle_text, .battle_won_text

	ctxt "Sono così furbo"
	line "che detesto"
	cont "Crobat."
	done

.before_battle_text
	ctxt "Ti credi una"
	line "volpe, eh?"

	para "Non sei niente in"
	line "confronto a me!"
	done

.battle_won_text
	ctxt "Non abbastanza"
	line "furbo!"
	done

Route69South_Trainer_3:
	trainer EVENT_ROUTE_69_TRAINER_3, HIKER, 15, .before_battle_text, .battle_won_text

	ctxt "Le escursioni son"
	line "più belle coi"
	cont "#mon!"
	done

.before_battle_text
	ctxt "Camminare piace"
	line "ai miei #mon"
	cont "quanto a me."
	done

.battle_won_text
	ctxt "Anche loro sanno"
	line "cos'è perdere!"
	done

Route69South_Trainer_4:
	trainer EVENT_ROUTE_69_TRAINER_4, BLACKBELT_T, 2, .before_battle_text, .battle_won_text

	ctxt "Devo allenarmi coi"
	line "miei #mon più"
	cont "duramente!"
	done

.before_battle_text
	ctxt "Ogni giorno vengo"
	line "qui ad allenarmi"
	para "coi miei fedeli"
	line "#mon!"
	done

.battle_won_text
	ctxt "Waaaargh!"
	done

Route69South_Trainer_5:
	trainer EVENT_ROUTE_69_TRAINER_5, COOLTRAINERM, 2, .before_battle_text, .battle_won_text

	ctxt "È importante"
	line "riconoscere i"
	para "propri difetti"
	line "per migliorare."

	para "Autodisciplina."
	done

.before_battle_text
	ctxt "Non puoi negare il"
	line "mio immenso"
	cont "talento!"
	done

.battle_won_text
	ctxt "Ammetto la"
	line "sconfitta."
	done

Route69South_Trainer_6:
	trainer EVENT_ROUTE_69_TRAINER_6, COOLTRAINERF, 1, .before_battle_text, .battle_won_text

	ctxt "Magari puoi"
	line "insegnarmi qualche"
	cont "trucco<...>"

	para "No?"

	para "Che maleducazione!"
	done

.before_battle_text
	ctxt "Quali sono i tuoi"
	line "metodi di lotta?"
	done

.battle_won_text
	ctxt "<...>Sul serio?"
	done

IlkBrotherHouseBlockLeaving:
	checkevent EVENT_ROUTE_69_ILK_BRO_TRAPPED
	sif false
		end
	showtext .text
	applymovement PLAYER, .move_player_up
	disappear PLAYER
	warpsound
	special Special_BattleTowerFade
	waitsfx
	warpfacing UP, ROUTE_69_ILKBROTHERHOUSE, 4, 9
	playmusic MUSIC_RIVAL_ENCOUNTER
	end

.move_player_up
	step_up
	step_end

.text
	ctxt "Ma dove stai"
	line "andando?"

	para "Torna dentro e"
	line "ferma quel pazzo"
	cont "scatenato!"
	sdone

Route69South_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 5
	warp_def 84, 6, 2, ROUTE_69_SOUTH_GATE
	warp_def 85, 6, 3, ROUTE_69_SOUTH_GATE
	warp_def 65, 11, 1, ROUTE_69_ILKBROTHERHOUSE
	warp_def 59, 14, 2, MOUND_UPPERAREA
	warp_def 5, 9, 3, ROUTE_69_NORTH_GATE

	;xy triggers
	db 1
	xy_trigger 0, 66, 11, IlkBrotherHouseBlockLeaving

	;signposts
	db 2
	signpost 69,  3, SIGNPOST_LOAD, Route69South_DirectionsSign
	signpost 83,  7, SIGNPOST_LOAD, Route69South_IslandSign

	;people-events
	db 10
	person_event SPRITE_HIKER, 19, 10, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, Route69South_Trainer_1, -1
	person_event SPRITE_HIKER, 24, 14, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route69South_Trainer_2, -1
	person_event SPRITE_HIKER, 39, 12, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, Route69South_Trainer_3, -1
	person_event SPRITE_BLACK_BELT, 48, 7, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 2, Route69South_Trainer_4, -1
	person_event SPRITE_COOLTRAINER_M, 58, 11, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route69South_Trainer_5, -1
	person_event SPRITE_COOLTRAINER_F,  8,  8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, Route69South_Trainer_6, -1
	person_event SPRITE_POKE_BALL, 63, 15, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, POTION, EVENT_ROUTE_69_ITEM_POTION
	person_event SPRITE_POKE_BALL, 79, 6, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, MIRACLE_SEED, EVENT_ROUTE_69_ITEM_MIRACLE_SEED
	person_event SPRITE_POKE_BALL, 52, 10, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, NUGGET, EVENT_ROUTE_69_ITEM_NUGGET
	person_event SPRITE_POKE_BALL, 34, 17, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_FURY_CUTTER, 0, EVENT_ROUTE_69_TM
