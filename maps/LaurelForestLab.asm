LaurelForestLab_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

LaurelForestLab_Trainer_1:
	trainer EVENT_LAUREL_FOREST_LAB_TRAINER_1, SCIENTIST, 1, .before_battle_text, .battle_won_text

	ctxt "Che creatura"
	line "fastidiosa."
	done

.before_battle_text
	ctxt "Come ha fatto la"
	line "guardia a far"
	para "passare questo"
	line "misero #mon?"

	para "Devo migliorare"
	line "il mio dispositivo"
	para "di controllo"
	line "mentale: va reso"
	cont "perfetto!"
	done

.battle_won_text
	ctxt "Finiti i #mon?"

	para "Impossibile!"
	done

LaurelForestLab_Trainer_2:
	trainer EVENT_LAUREL_FOREST_LAB_TRAINER_2, SCIENTIST, 2, .before_battle_text, .battle_won_text

	ctxt "Se solo potessi"
	line "capire cosa"
	cont "stiamo facendo."
	done

.before_battle_text
	ctxt "Ah, un'altra"
	line "buona cavia!"
	done

.battle_won_text
	ctxt "Volevo solo"
	line "catturarti per"
	para "potenziare le tue"
	line "doti naturali."
	done

LaurelForestLab_Totodile:
	setevent EVENT_POKEONLY_TOTODILE
	setevent EVENT_BROOKLYN_IN_FOREST
	callasm RemoveSecondPartyMember
	opentext
	writetext .totodile_text
	restorecustchar
	restoresecondpokemon
	clearflag ENGINE_POKEMON_MODE
	clearflag ENGINE_USE_TREASURE_BAG
	blackoutmod LAUREL_CITY
	warp LAUREL_FOREST_MAIN, 36, 4
	spriteface PLAYER, LEFT
	showemote EMOTE_HEART, 4, 40
	applymovement 4, .brooklyn_approaches
	showtext .brooklyn_gets_totodile_text
	applymovement 4, .brooklyn_moves_back
	disappear 4
	clearevent EVENT_BROOKLYN_IN_FOREST
	end

.brooklyn_approaches
	big_step_right
	big_step_right
	big_step_right
	step_end

.brooklyn_moves_back
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	big_step_left
	step_end

.brooklyn_gets_totodile_text
	ctxt "Oh, mi sei"
	line "mancato tanto,"
	cont "piccolo Totodile!"

	para "Grazie infinite!"

	para "Ah, se vuoi"
	line "lottare con me,"
	para "vieni alla mia"
	line "Palestra a Laurel"
	cont "City."
	sdone

.totodile_text
	ctxt "Wow, ce l'hai"
	line "fatta!"

	para "Però non so se"
	line "voglio tornare"
	para "dalla mia"
	line "padrona o no."

	para "È così"
	line "fastidiosa."

	para "<...>"

	para "Aspetta, hai"
	line "visto un Charizard"
	cont "manipolato?"

	para "Meglio non"
	line "rischiare:"
	cont "andiamocene!"
	sdone

LaurelForestLab_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $f, $a, 3, LAUREL_FOREST_POKEMON_ONLY
	warp_def $f, $b, 3, LAUREL_FOREST_POKEMON_ONLY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_SCIENTIST, 15, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 4, LaurelForestLab_Trainer_1, EVENT_LAUREL_FOREST_LAB_TRAINER_1
	person_event SPRITE_SCIENTIST, 12, 11, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 3, LaurelForestLab_Trainer_2, EVENT_LAUREL_FOREST_LAB_TRAINER_2
	person_event SPRITE_TOTODILE, 1, 5, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, LaurelForestLab_Totodile, EVENT_POKEONLY_TOTODILE
