LaurelForestCharizardCave_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_TILES, .set_blocks

.set_blocks
	checkevent EVENT_0
	sif false
		return
	changemap LaurelForestCharizardCaveButton1_BlockData
	return

LaurelForestCharizardCaveButton1_BlockData: INCBIN "maps/blk/LaurelForestCharizardCaveButton1_BlockData.ablk.lz"

LaurelForestCharizardCaveButton1:
	checkevent EVENT_0
	sif true
		jumptext LaurelForestCharizardCave_AlreadyPushedText
	showtext LaurelForestCharizardCave_PushedButtonText
	playsound SFX_STRENGTH
	changemap LaurelForestCharizardCaveButton1_BlockData
	reloadmappart
	waitsfx
	setevent EVENT_0
	end

LaurelForestCharizardCaveButton2:
	checkevent EVENT_0
	sif false
		jumptext LaurelForestCharizardCave_AlreadyPushedText
	showtext LaurelForestCharizardCave_PushedButtonText
	playsound SFX_STRENGTH
	changemap LaurelForestCharizardCave_BlockData
	reloadmappart
	waitsfx
	clearevent EVENT_0
	end

LaurelForestCharizardCave_PushedButtonText:
	ctxt "Hai premuto il"
	line "pulsante."
	sdone

LaurelForestCharizardCave_AlreadyPushedText:
	ctxt "Il pulsante è già"
	line "stato premuto."
	done

LaurelForestCharizardCaveCharmander:
	faceplayer
	cry CHARMANDER
	jumptext .text

.text
	ctxt "C'è mancato poco."
	line "Meno male!"

	para "Sono salvo!"
	done

LaurelForestCharizardCaveMom:
	faceplayer
	cry CHARIZARD
	jumptext .text

.text
	ctxt "Spesso mi chiedo"
	line "come il mio"
	para "compagno voglia"
	line "crescere nostro"
	para "figlio<...> ma devi"
	line "capire che è una"
	para "tradizione della"
	line "sua famiglia."
	done

LaurelForestCharizardCaveDad:
	faceplayer
	cry CHARIZARD
	checkevent EVENT_POKEONLY_CHARIZARD_MOVED_BOULDER
	sif true
		jumptext .already_moved_boulder_text
	showtext .first_interaction_text
	applymovement 4, .move_dad_to_boulder
	applymovement 8, .move_boulder
	disappear 8
	playsound SFX_STRENGTH
	earthquake 80
	applymovement 4, .move_dad_back
	setevent EVENT_POKEONLY_CHARIZARD_MOVED_BOULDER
	closetextend

.move_dad_to_boulder
	jump_step_right
	step_up
	step_up
	step_left
	step_left
	step_left
	step_left
	step_up
	turn_head_left
	step_end

.move_boulder
	step_right
	step_up
	fast_jump_step_left
	stop_sliding
	step_end

.move_dad_back
	step_right
	step_right
	step_right
	step_right
	step_down
	step_down
	step_down
	jump_step_left
	turn_head_down
	step_end

.first_interaction_text
	ctxt "Mio figlio mi ha"
	line "deluso<...>"

	para "Ha avuto bisogno"
	line "d'aiuto per"
	para "tornare a casa,"
	line "invece di"
	para "attraversare a"
	line "nuoto l'acqua."

	para "Immagino non"
	line "sappia nuotare<...>"
	para "e meglio averlo"
	line "scoperto."

	para "<...>"

	para "Come sarebbe, stai"
	line "cercando delle"
	cont "Scaglie Curo?"

	para "Certi scienziati"
	line "ci hanno"
	para "incatenati solo"
	line "per scavare un"
	cont "tunnel."

	para "Ovviamente mi"
	line "sono liberato da"
	para "solo e ho slegato"
	line "la mia compagna."

	para "Speravo che mio"
	line "figlio si"
	para "liberasse da sé,"
	line "mostrando la sua"
	para "vera forza,"
	line "invece<...>"

	para "Comunque, genitori"
	line "a parte<...>"

	para "Ricordo che uno"
	line "di loro si"
	para "lamentava di aver"
	line "perso una scaglia:"
	para "magari è in quel"
	line "tunnel?"

	para "L'ho bloccato per"
	line "impedire a mio"
	para "figlio di andare"
	line "a esplorare."

	para "Se vuoi scendere"
	line "a giocare con<...>"
	para "quello che hanno"
	line "fatto quelle"
	para "canaglie di umani,"
	line "fai pure."

	para "Ti apro la via:"
	line "solo uno forte"
	para "come me può"
	line "farlo."
	sdone

.already_moved_boulder_text
	ctxt "Questi umani"
	line "saranno fastidiosi"
	cont "e patetici, ma<...>"

	para "Stanno spingendo"
	line "mio figlio al"
	para "limite, ben oltre"
	line "quanto fece mio"
	para "padre con me."

	para "La nobile stirpe"
	line "della nostra"
	para "famiglia andrà"
	line "avanti per sempre."
	done

LaurelForestCharizardCaveBoulder:
	ctxt "Un pesante macigno"
	line "blocca la via."
	done

LaurelForestCharizardCave_MapEventHeader:: db 0, 0

.Warps
	db 7
	warp_def 17, 9, 4, LAUREL_FOREST_POKEMON_ONLY
	warp_def 5, 3, 7, LAUREL_FOREST_CHARIZARD_CAVE
	warp_def 3, 7, 4, LAUREL_FOREST_CHARIZARD_CAVE
	warp_def 3, 37, 3, LAUREL_FOREST_CHARIZARD_CAVE
	warp_def 23, 22, 6, LAUREL_FOREST_CHARIZARD_CAVE
	warp_def 14, 10, 5, LAUREL_FOREST_CHARIZARD_CAVE
	warp_def 27, 5, 2, LAUREL_FOREST_CHARIZARD_CAVE

.CoordEvents
	db 0

.BGEvents
	db 5
	signpost 1, 27, SIGNPOST_READ, LaurelForestCharizardCaveButton1
	signpost 9, 37, SIGNPOST_READ, LaurelForestCharizardCaveButton2
	signpost 15, 37, SIGNPOST_READ, LaurelForestCharizardCaveButton1
	signpost 21, 27, SIGNPOST_READ, LaurelForestCharizardCaveButton1
	signpost 21, 23, SIGNPOST_READ, LaurelForestCharizardCaveButton2

.ObjectEvents
	db 7
	person_event SPRITE_CHARMANDER, 14, 14, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, LaurelForestCharizardCaveCharmander, -1
	person_event SPRITE_DRAGON, 6, 7, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, LaurelForestCharizardCaveMom, -1
	person_event SPRITE_DRAGON, 5, 12, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, LaurelForestCharizardCaveDad, -1
	person_event SPRITE_POKE_BALL, 20, 34, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CURO_SHARD, EVENT_LAUREL_POKEMONONLY_CUROSHARD_CHARIZARD
	person_event SPRITE_POKE_BALL, 24, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 3, MINING_PICK, EVENT_LAUREL_POKEMONONLY_MININGPICKS
	person_event SPRITE_ROCK, 8, 3, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, smashrock, -1
	person_event SPRITE_BOULDER, 2, 9, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXT, 0, LaurelForestCharizardCaveBoulder, EVENT_POKEONLY_CHARIZARD_MOVED_BOULDER
