MagikarpCavernsMain_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 2
	dbw MAPCALLBACK_OBJECTS, .TryHidingTunodBlocker
	dbw MAPCALLBACK_NEWMAP, .TryHidingTunodBlocker

.TryHidingTunodBlocker
	checkflag ENGINE_MARSHBADGE
	sif true
		setevent EVENT_0
	return

MagikarpCavernsMainTrialNPC:
	faceplayer
	checkevent EVENT_MAGIKARP_TEST
	sif true
		jumptext .already_completed_text
	opentext
	writetext .introduction_text
	yesorno
	sif false
		jumptext .refused_text
	copybytetovar wNumItems
	sif >, MAX_ITEMS - 5
		jumptext .big_bag
	showtext .accepted_text
	setflag ENGINE_POKEMON_MODE
	setflag ENGINE_CUSTOM_PLAYER_SPRITE
	writecode VAR_MOVEMENT, PLAYER_NORMAL
	callasm .SetPlayerSpriteAsMagikarp
	warp MAGIKARP_CAVERNS_RAPIDS, 10, 11
	end

.SetPlayerSpriteAsMagikarp:
	ld a, MAGIKARP
	ld [wPokeonlyMainSpecies], a
	ld a, SPRITE_WALKING_MAGIKARP
	ld [wPlayerSprite], a
	ret

.introduction_text
	ctxt "Benvenuto!"

	para "Hai trovato la"
	line "strada in mezzo al"
	cont "pesce sacro?"

	para "<...>"

	para "Oh, non hai notato"
	line "la forma di questa"
	cont "grotta?"

	para "Ho disposto le"
	line "rocce a immagine"
	para "del #mon che"
	line "io venero."

	para "Sì, il maestoso"
	line "#mon pesce"
	cont "detto Magikarp!"

	para "Le storie del"
	line "passato lo dicono"
	para "più potente di"
	line "quanto sia oggi."

	para "Nella mia famiglia"
	line "si narra che gli"
	para "avi pregassero"
	line "ogni giorno perché"
	para "il pesce tornasse"
	line "agli antichi"
	cont "fasti."

	para "<...>"

	para "Che vuol dire"
	line "<``>Gyarados<''>?"

	para "BLASFEMIA!"

	para "Parlo della sua"
	line "forma originaria."

	para "Sai che c'è? Ho"
	line "chiuso coi"
	cont "miscredenti."

	para "<...>"

	para "Come dici?"

	para "Il passaggio nella"
	line "foresta è chiuso?"

	para "AHAH!"

	para "<...>Sai che ti dico?"

	para "Dirò a quel tizio"
	line "di spostarsi<...>"

	para "<...>se farai un"
	line "piccolo compito"
	cont "per me."

	para "Io ho il potere di"
	line "trasformarti in un"
	cont "vero Magikarp."

	para "Davvero!"
	line "Non mento mai!"

	para "In quella forma"
	line "leggendaria,"
	para "proverai ciò che i"
	line "Magikarp di tutto"
	para "il mondo vivono"
	line "ogni giorno."

	para "Ovvero: navigare"
	line "nelle rapide."

	para "Così forse non li"
	line "riterrai più tanto"
	cont "<``>deboli<''>."

	para "E ricorda: una"
	line "volta iniziata la"
	para "prova, non ti"
	line "ritrasformerò"
	para "finché non l'avrai"
	line "completata."

	para "Affare fatto?"
	done

.accepted_text
	ctxt "Bene<...>"

	para "Vai!"
	sdone

.already_completed_text
	ctxt "Un ottimo lavoro,"
	line "davvero."
	done

.refused_text
	ctxt "Come preferisci."

	para "Ma ricorda: il mio"
	line "confratello non si"
	para "sposterà senza il"
	line "mio permesso."
	done

.big_bag
	ctxt "Vuoi portare una"
	line "Borsa così piena,"
	cont "da Magikarp?"

	para "Lascia un po' di"
	line "roba nel PC."
	done

MagikarpCavernsMainSage:
	faceplayer
	opentext
	checkevent EVENT_0
	sif false
		jumptext .block_text
	writetext .before_battle_text
	waitbutton
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer SAGE, 8
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	setevent EVENT_WON_AGAINST_MAGIKARP_SAGE
	writetext .after_battle_text
	waitbutton
	special FadeOutPalettes
	disappear 6
	special Special_ReloadSpritesNoPalettes
	cry MAGIKARP
	reloadmap
	end

.block_text
	ctxt "Un momento."

	para "A nord della"
	line "grotta si trovano"
	para "le regioni di"
	line "Tunod e Rankor."

	para "Non hai la forza"
	line "per affrontare gli"
	para "Allenatori di"
	line "quelle terre."

	para "Torna dopo aver"
	line "esplorato il"
	para "mondo, creatura"
	line "mia!"
	done

.before_battle_text
	ctxt "Creatura mia!"

	para "Dai tuoi piedi"
	line "provati e dai"
	para "tuoi occhi esperti"
	line "vedo che hai"
	para "ammirato il mondo"
	line "in tutta la sua"
	cont "fantasmagoria."

	para "Ti prego, ardo dal"
	line "desiderio di veder"
	cont "ciò che hai colto."

	para "Andate, miei"
	line "fedeli!"
	done

.battle_won_text
	ctxt "Perbacco!"

	para "I miei fedeli sono"
	line "stati sconfitti!"
	done

.after_battle_text
	ctxt "È chiaro che hai"
	line "imparato tutto ciò"
	para "che questo mondo"
	line "può insegnarti."

	para "Ma l'universo ha"
	line "molto altro da"
	cont "insegnarci!"

	para "Ricorda, giovane"
	line "creatura<...>"

	para "I Magikarp saranno"
	line "sempre al tuo"
	para "fianco: ti"
	line "guideranno, ti"
	cont "plasmeranno<...>"

	para "Sono in ogni"
	line "essere vivente!"

	para "Va', impara altro"
	line "sul mondo!"

	para "Io veglierò sempre"
	line "su di te<...>"
	done


MagikarpCavernsMain_MapEventHeader:: db 0, 0

.Warps: db 16
	warp_def 11, 3, 8, MAGIKARP_CAVERNS_MAIN
	warp_def 3, 13, 3, MAGIKARP_CAVERNS_MAIN
	warp_def 15, 27, 2, MAGIKARP_CAVERNS_MAIN
	warp_def 7, 55, 7, MAGIKARP_CAVERNS_MAIN
	warp_def 19, 57, 14, MAGIKARP_CAVERNS_MAIN
	warp_def 23, 45, 11, MAGIKARP_CAVERNS_MAIN
	warp_def 21, 31, 4, MAGIKARP_CAVERNS_MAIN
	warp_def 37, 3, 1, MAGIKARP_CAVERNS_MAIN
	warp_def 45, 17, 12, MAGIKARP_CAVERNS_MAIN
	warp_def 47, 23, 13, MAGIKARP_CAVERNS_MAIN
	warp_def 31, 35, 6, MAGIKARP_CAVERNS_MAIN
	warp_def 29, 41, 9, MAGIKARP_CAVERNS_MAIN
	warp_def 29, 49, 10, MAGIKARP_CAVERNS_MAIN
	warp_def 57, 35, 5, MAGIKARP_CAVERNS_MAIN
	warp_def 57, 17, 3, LAUREL_CITY
	warp_def 9, 27, 1, ROUTE_87

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 5
	person_event SPRITE_POKE_BALL, 21, 17, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, HARD_STONE, EVENT_MAGIKARP_CAVERNS_MAIN_ITEM_HARD_STONE
	person_event SPRITE_POKE_BALL, 21, 33, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PRISM_SCALE, EVENT_MAGIKARP_CAVERNS_MAIN_ITEM_PRISM_SCALE
	person_event SPRITE_ELDER, 32, 18, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, MagikarpCavernsMainTrialNPC, -1
	person_event SPRITE_BOULDER, 25, 45, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_ELDER, 10, 27, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, MagikarpCavernsMainSage, EVENT_WON_AGAINST_MAGIKARP_SAGE
