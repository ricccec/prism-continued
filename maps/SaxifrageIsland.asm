SaxifrageIsland_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw MAPCALLBACK_NEWMAP, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_SAXIFRAGE_ISLAND
	return

SaxifrageIslandHiddenItem:
	dw EVENT_SAXIFRAGE_ISLAND_HIDDENITEM_REVIVE
	db REVIVE

SaxifrageIslandDescriptionSign:
	ctxt "Isola a difesa dei"
	next "cittadini dai"
	next "criminali perico-"
	next "losi"
	done

SaxifrageIslandNPC1:
	ctxt "I detenuti di quel"
	line "carcere inventano"
	para "le storie più"
	line "assurde."

	para "Uno giura di"
	line "vedere di notte"
	para "nei corridoi un"
	line "paio di occhi"
	cont "rossi luminosi."
	done

SaxifrageIslandNPC2:
	ctxt "Aspetto che il mio"
	line "ragazzo finisca"
	cont "di scontare la"
	cont "pena."

	para "Lo aspetterò per"
	line "sempre, vero?"
	done

SaxifrageIslandNPC3:
	ctxt "Abbiamo eretto un"
	line "muro che blocca"
	para "l'entrata, così"
	line "nessuno può"
	cont "evadere."
	done

SaxifrageIslandNPC4:
	ctxt "Ti do una dritta"
	line "preziosa."

	para "Presente l'entrata"
	line "della grotta"
	para "nascosta a ovest"
	line "delle rovine sul"
	cont "Percorso 78?"

	para "Non entrarci senza"
	line "vestiti pesanti!"

	para "Io ho provato a"
	line "esplorarla in"
	cont "costume da bagno."

	para "Il mio corpo non è"
	line "mai tornato la"
	para "statua greca che"
	line "era<...>"

	para "Che c'è, non mi"
	line "credi?"

	para "Sai, nemmeno tu"
	line "sei un granché."
	done

SaxifrageIslandArrest:
	checkevent EVENT_ARRESTED
	sif true
		end
	applymovement 11, .guard_approaches_player
	opentext
	writetext .show_ID_text
	takeitem FAKE_ID, 1
	waitbutton
	warp PRISON_F1, 20, 6
	showtext .arrested_text
	setevent EVENT_ARRESTED
	applymovement 4, .guard_leaves
	blackoutmod PRISON_F1
	disappear 4
	end

.guard_approaches_player
	step_left
	step_left
	step_left
	step_up
	turn_head_up
	step_end

.guard_leaves
	rept 7
		step_right
	endr
	step_end

.show_ID_text
	ctxt "Alt!"

	para "Fammi vedere un"
	line "documento."

	para "<...>"

	para "Ahah, oh, ti credi"
	line "in gamba, eh?"

	para "Un ID Falso con me"
	line "non funziona."

	para "Devi venire con"
	line "me."
	done

.arrested_text
	ctxt "Devi restare qui."

	para "Non considerarlo"
	line "un arresto."

	para "Al momento non"
	line "sappiamo bene che"
	cont "fare di te."

	para "Non arrivano molti"
	line "ragazzini a"
	cont "Saxifrage."

	para "Di solito<...>"

	para "Passa di continuo"
	line "gente che dice di"
	para "voler sfidare"
	line "Cadence in una"
	para "lotta in Palestra,"
	line "ma poi finisce che"
	para "cerca di far"
	line "evadere i compari"
	cont "di prigione."

	para "Ora, non so con"
	line "che scopo tu sia"
	para "qui di preciso, ma"
	line "lo scopriremo"
	cont "domani."
	sdone

SaxifrageIslandPaletteBlue:
	faceplayer
	opentext
	checkevent EVENT_PALETTE_BLUE
	sif true
		jumptext .already_gave_key_text
	writetext .introduction_text
	verbosegiveitem CAGE_KEY, 1
	sif false
		jumptext .no_space_text
	setevent EVENT_PALETTE_BLUE
	endtext

.introduction_text
	ctxt "Hanno preso anche"
	line "te?"

	para "Io sono finito"
	line "qui, Pink a"
	para "Eagulou City, e"
	line "Red<...> in qualche"
	para "modo è riuscito a"
	line "scappare."

	para "<...>"

	para "Mi chiedi come"
	line "sono finito qui?"

	para "Beh<...>"

	para "Dopo che mi hanno"
	line "mandato qui,"
	para "Varaneous, il"
	line "#mon che Red"
	para "ha svegliato, è"
	line "venuto e ha"
	para "creato quel"
	line "passaggio là"
	cont "dietro."

	para "Red diceva che"
	line "Varaneous sapeva"
	para "dove fossero gli"
	line "altri Guardiani."

	para "Forse sta cercando"
	line "di riportare le"
	para "sfere agli altri"
	line "Guardiani."

	para "Comunque sì, col"
	line "passaggio che ha"
	para "creato sono"
	line "evaso e sono"
	cont "finito qui."

	para "Ah, già: ho"
	line "trovato questa"
	para "cosa in casa del"
	line "direttore."

	para "Prendila, ti"
	line "prego."

	para "Magari Varaneous è"
	line "ancora in giro."

	para "Ho il vago"
	line "presentimento che"
	para "tu possa riuscire"
	line "a domarlo."
	sdone

.already_gave_key_text
	ctxt "Cerca i Guardiani,"
	line "ti prego."
	done

.no_space_text
	ctxt "Libera un po' di"
	line "spazio nella"
	para "Borsa, se non ti"
	line "spiace."
	done

SaxifrageIsland_MapEventHeader:: db 0, 0

.Warps: db 7
	warp_def 23, 16, 1, PRISON_F1
	warp_def 35, 2, 2, SAXIFRAGE_GYM
	warp_def 11, 25, 1, SAXIFRAGE_POKECENTER
	warp_def 37, 27, 1, SAXIFRAGE_MART
	warp_def 19, 2, 4, SAXIFRAGE_EXITS
	warp_def 3, 26, 1, SAXIFRAGE_EXITS
	warp_def 3, 7, 1, SAXIFRAGE_WARDENS_HOUSE

.CoordEvents: db 1
	xy_trigger 0, 20, 2, SaxifrageIslandArrest

.BGEvents: db 2
	signpost 30, 18, SIGNPOST_LOAD, SaxifrageIslandDescriptionSign
	signpost 17, 8, SIGNPOST_ITEM, SaxifrageIslandHiddenItem

.ObjectEvents: db 11
	person_event SPRITE_PALETTE_PATROLLER, 20, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SaxifrageIslandPaletteBlue, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_OFFICER, 31, 11, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, SaxifrageIslandNPC1, -1
	person_event SPRITE_LASS, 22, 21, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SaxifrageIslandNPC2, -1
	person_event SPRITE_OFFICER, 24, 17, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, SaxifrageIslandNPC3, -1
	person_event SPRITE_BOULDER, 25, 9, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_BOULDER, 13, 7, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_BOULDER, 24, 8, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_BOULDER, 6, 13, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_BOULDER, 8, 28, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_OFFICER, 22, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_ARRESTED
	person_event SPRITE_HIKER, 39, 22, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, SaxifrageIslandNPC4, -1
