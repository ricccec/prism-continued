LaurelForestBeach_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 2
	dbw MAPCALLBACK_OBJECTS, .hide_pikachu
	dbw MAPCALLBACK_NEWMAP, .hide_pikachu

.hide_pikachu
	setevent EVENT_1
	return

LaurelForestBeachSwitch:
	opentext
	writetext .switch_push_it_text
	yesorno
	sif false
		jumptext .not_pushed_text
	writetext .pushed_text
	playsound SFX_SWITCH_POKEMON
	checkevent EVENT_0
	sif true, then
		changemap LaurelForestBeach_BlockData
		clearevent EVENT_0
	selse
		changemap .no_water_block_data
		setevent EVENT_0
	sendif
	endtext

.switch_push_it_text
	ctxt "Oooh, un"
	line "interruttore!"

	para "Premerlo?"
	done

.not_pushed_text
	ctxt "E va bene,"
	line "coniglio!"
	done

.pushed_text
	ctxt "Chi resisterebbe?"
	done

.no_water_block_data: INCBIN "maps/blk/LaurelForestBeach_NoWater.ablk.lz"

LaurelForestBeachSurskit:
	faceplayer
	cry SURSKIT
	jumptext .text

.text
	ctxt "Vengo da molto"
	line "lontano<...>"

	para "La marea mi ha"
	line "spinto su questa"
	para "riva e la corrente"
	line "è troppo forte"
	para "per riportarmi a"
	line "casa."

	para "Chissà cosa causa"
	line "queste strane"
	cont "maree?"
	done

LaurelForestBeachXatu:
	faceplayer
	cry XATU
	jumptext .text

.text
	ctxt "C'era una vena di"
	line "scaglie che"
	para "rigenerano la"
	line "mente, dette"
	cont "<``>Scaglie Curo<''>."

	para "La nostra"
	line "comunità le usava"
	para "per mantenere la"
	line "lucidità nei"
	cont "momenti di stress."

	para "Per ottenere"
	line "l'effetto bastano"
	cont "3 scaglie."

	para "Ma da poco gli"
	line "scienziati hanno"
	para "bloccato"
	line "l'accesso alla"
	cont "vena."

	para "Vogliono"
	line "raccoglierle fino"
	cont "all'ultima!"

	para "Però la comunità"
	line "ne conserva"
	cont "ancora qualcuna."

	para "Se te ne serve"
	line "una, guarda in"
	para "giro e parla con"
	line "gli abitanti."
	done

LaurelForestBeachWartortle:
	faceplayer
	cry WARTORTLE
	checkevent EVENT_POKEONLY_BEAT_WARTORTLE
	sif true
		jumptext .already_beaten_text
	opentext
	writetext .before_battle_text
	writecode VAR_BATTLETYPE, BATTLETYPE_TRAP
	loadwildmon WARTORTLE, 22
	startbattle
	reloadmapafterbattle
	setevent EVENT_POKEONLY_BEAT_WARTORTLE
	jumptext .after_battle_text

.before_battle_text
	ctxt "-sospiro-"

	para "Da quando hanno"
	line "messo lì quella"
	para "strana macchina,"
	line "la mia spiaggia è"
	para "piena di"
	line "intrusi!"

	para "E poi, tu che ci"
	line "fai qui?"

	para "Via dalla mia"
	line "spiaggia, o te ne"
	cont "pentirai!"
	sdone

.after_battle_text
	ctxt "Va bene,"
	line "condividerò."

	para "Ma d'ora in poi"
	line "stammi alla"
	cont "larga."
	done

.already_beaten_text
	ctxt "Te l'ho detto:"
	line "stammi alla larga!"
	done

LaurelForestBeachFruitTree:
	checkevent EVENT_POKEONLY_FRUIT_TREE_2_DEAD
	sif true
		jumptext .dead_tree_text
	opentext
	writetext .last_berry_text
	giveitem ORAN_BERRY, 1
	writetext .picked_berry_text
	playwaitsfx SFX_ITEM
	waitbutton
	setevent EVENT_POKEONLY_FRUIT_TREE_2_DEAD
	checkevent EVENT_POKEONLY_PIKACHU_IN_PARTY
	closetext
	sif false
		end
	checkcode VAR_FACING
	sif =, DOWN
		moveperson 7, 6, 13
	appear 7
	faceperson 7, PLAYER
	faceperson PLAYER, 7
	cry PIKACHU
	showtext .pikachu_comments_text
	disappear 7
	end

.dead_tree_text
	ctxt "Questo albero non"
	line "darà più"
	cont "Bacche<...>"
	done

.last_berry_text
	ctxt "L'albero sembra"
	line "danneggiato<...>"

	para "È rimasta una"
	line "Baccarancia."

	para "Tanto vale"
	line "coglierla!"
	prompt

.picked_berry_text
	ctxt "Hai colto la"
	line "Bacca!"
	done

.pikachu_comments_text
	ctxt "Questa Bacca"
	line "sembra deliziosa!"

	para "Ma possiamo"
	line "trovare di"
	cont "meglio."

	para "Cerchiamone"
	line "altre!"
	sdone

LaurelForestBeach_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 1, 8, 1, LAUREL_FOREST_POKEMON_ONLY
	warp_def 2, 8, 2, LAUREL_FOREST_POKEMON_ONLY

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 15, 7, SIGNPOST_READ, LaurelForestBeachSwitch

.ObjectEvents
	db 6
	person_event SPRITE_SURSKIT, 10, 11, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, LaurelForestBeachSurskit, -1
	person_event SPRITE_XATU, 16, 13, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LaurelForestBeachXatu, -1
	person_event SPRITE_WARTORTLE, 14, 10, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, LaurelForestBeachWartortle, -1
	person_event SPRITE_FRUIT_TREE, 15, 6, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, LaurelForestBeachFruitTree, -1
	person_event SPRITE_POKE_BALL, 12, 15, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, GIANT_ROCK, EVENT_POKEONLY_GOT_ROCK_1
	person_event SPRITE_PIKACHU, 16, 7, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_1
