PhloxLab2F_MapScriptHeader::

.Triggers: db 0

.Callbacks: db 1
	dbw MAPCALLBACK_TILES, .tiles

.tiles
	varblocks PhloxLabF2DoorBlocks
	return

PhloxLabHiddenItem_1:
	opentext
	checkevent EVENT_PHLOX_LAB_HIDDENITEM_MAX_REVIVE
	sif false, then
		setevent EVENT_PHLOX_LAB_HIDDENITEM_MAX_REVIVE
		verbosegiveitem MAX_REVIVE
		waitbutton
		closetextend
	selse
		farjumptext TrashCanText
		waitbutton
		closetextend
	sendif

PhloxLabF2DoorBlocks:
	db 17
	varblock1  2,  2, EVENT_PHLOX_LAB_POKEMON_DOOR_1, $ff, $68
	varblock1 20, 20, EVENT_PHLOX_LAB_POKEMON_DOOR_1, $ff, $89
	varblock1  6,  2, EVENT_PHLOX_LAB_POKEMON_DOOR_2, $ff, $68
	varblock1 10, 22, EVENT_PHLOX_LAB_POKEMON_DOOR_2, $ff, $87
	varblock1 10, 24, EVENT_PHLOX_LAB_POKEMON_DOOR_2, $ff, $87
	varblock1 10,  2, EVENT_PHLOX_LAB_POKEMON_DOOR_3, $ff, $68
	varblock1 18,  2, EVENT_PHLOX_LAB_POKEMON_DOOR_4, $ff, $65
	varblock1  4, 18, EVENT_PHLOX_LAB_POKEMON_DOOR_4, $ff, $89
	varblock1 22,  2, EVENT_PHLOX_LAB_POKEMON_DOOR_5, $ff, $65
	varblock1 18, 14, EVENT_PHLOX_LAB_POKEMON_DOOR_5, $ff, $7b
	varblock1 18, 16, EVENT_PHLOX_LAB_POKEMON_DOOR_5, $ff, $5f
	varblock1 26,  2, EVENT_PHLOX_LAB_POKEMON_DOOR_6, $ff, $65
	varblock2 18, 12, EVENT_PHLOX_LAB_POKEMON_DOOR_3, EVENT_PHLOX_LAB_POKEMON_DOOR_6, $ff, $75, $ff, $79
	varblock2 20, 12, EVENT_PHLOX_LAB_POKEMON_DOOR_3, EVENT_PHLOX_LAB_POKEMON_DOOR_6, $ff, $76, $ff, $7a
	varblock2 22, 12, EVENT_PHLOX_LAB_POKEMON_DOOR_3, EVENT_PHLOX_LAB_POKEMON_DOOR_6, $ff, $76, $ff, $7a
	varblock2 24, 12, EVENT_PHLOX_LAB_POKEMON_DOOR_3, EVENT_PHLOX_LAB_POKEMON_DOOR_6, $ff, $76, $ff, $7a
	varblock2 26, 12, EVENT_PHLOX_LAB_POKEMON_DOOR_3, EVENT_PHLOX_LAB_POKEMON_DOOR_6, $ff, $76, $ff, $7a

PhloxLabF2Door1:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_1
	sif true
		end
	checkitem CAGE_CARD_1
	sif false
		jumptext .door_text
	scall PhloxOpenDoorDialogue
	takeitem CAGE_CARD_1
	setevent EVENT_PHLOX_LAB_POKEMON_DOOR_1
	setlasttalked 8
	scall PokemonExitRight
	playsound SFX_MEGA_PUNCH
	earthquake 80
	end

.door_text
	ctxt "Porta 1"

	para "Soggetto:"
	line "Hitmonchan"

	para "Origine:"
	line "Memoride"
	done

PhloxLabF2Door2:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_2
	sif true
		end
	checkitem CAGE_CARD_2
	sif false
		jumptext .door_text
	scall PhloxOpenDoorDialogue
	takeitem CAGE_CARD_2
	setevent EVENT_PHLOX_LAB_POKEMON_DOOR_2
	setlasttalked 9
	scall PokemonExitRight
	playsound SFX_MOONLIGHT
	end

.door_text
	ctxt "Porta 2"

	para "Soggetto:"
	line "Glaceon"

	para "Origine:"
	line "Ignota (preso a"
	cont "Phlox Town)"
	done

PhloxLabF2Door3:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_3
	sif true
		end
	checkitem CAGE_CARD_3
	sif false
		jumptext .door_text
	scall PhloxOpenDoorDialogue
	takeitem CAGE_CARD_3
	setevent EVENT_PHLOX_LAB_POKEMON_DOOR_3
	setlasttalked 10
	scall PokemonExitRight
	playsound SFX_HYDRO_PUMP
	earthquake 80
	end

.door_text
	ctxt "Porta 3"

	para "Soggetto:"
	line "Blastoise"

	para "Origine:"
	line "Olivinopoli"
	done

PhloxLabF2Door4:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_4
	sif true
		end
	checkitem CAGE_CARD_4
	sif false
		jumptext .door_text
	scall PhloxOpenDoorDialogue
	takeitem CAGE_CARD_4
	setevent EVENT_PHLOX_LAB_POKEMON_DOOR_4
	setlasttalked 11
	scall PokemonExitLeft
	playsound SFX_GS_INTRO_CHARIZARD_FIREBALL
	earthquake 80
	end

.door_text
	ctxt "Porta 4"

	para "Soggetto:"
	line "Magmortar"

	para "Origine:"
	line "Cuordilava"
	done

PhloxLabF2Door5:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_5
	sif true
		end
	checkitem CAGE_CARD_5
	sif false
		jumptext .door_text
	scall PhloxOpenDoorDialogue
	takeitem CAGE_CARD_5
	setevent EVENT_PHLOX_LAB_POKEMON_DOOR_5
	setlasttalked 12
	scall PokemonExitLeft
	playwaitsfx SFX_THUNDERSHOCK
	playsound SFX_WALL_OPEN
	end

.door_text
	ctxt "Porta 5"

	para "Soggetto:"
	line "Ampharos"

	para "Origine:"
	line "Ignota (preso a"
	cont "Unima)"
	done

PhloxLabF2Door6:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_6
	sif true
		end
	checkitem CAGE_CARD_6
	sif false
		jumptext .door_text
	scall PhloxOpenDoorDialogue
	takeitem CAGE_CARD_6
	setevent EVENT_PHLOX_LAB_POKEMON_DOOR_6
	setlasttalked 13
	scall PokemonExitLeft
	playsound SFX_HYDRO_PUMP
	earthquake 80
	end

.door_text
	ctxt "Porta 6"

	para "Soggetto:"
	line "Milotic"

	para "Origine:"
	line "Phenac City"
	done

PhloxOpenDoorDialogue:
	opentext
	writetext .open_door_text
	playsound SFX_ENTER_DOOR
	end

.open_door_text
	ctxt "La CartaCella ha"
	line "aperto la porta!"
	sdone

PokemonExitRight:
	varblocks PhloxLabF2DoorBlocks
	closetext
	applymovement PLAYER, .player_step_aside
	applymovement LAST_TALKED, .mon_walk_away_1
	spriteface PLAYER, RIGHT
	applymovement LAST_TALKED, .mon_walk_away_2
	disappear LAST_TALKED
	end

.player_step_aside
	step_right
	turn_head_left
	step_end

.mon_walk_away_1
	step_left
	rept 4
		step_down
	endr
	step_right
	step_end

.mon_walk_away_2
	rept 7
		step_right
	endr
	step_end

PokemonExitLeft:
	varblocks PhloxLabF2DoorBlocks
	closetext
	applymovement PLAYER, .player_step_aside
	applymovement LAST_TALKED, .mon_walk_away_1
	spriteface PLAYER, LEFT
	applymovement LAST_TALKED, .mon_walk_away_2
	disappear LAST_TALKED
	end

.player_step_aside
	step_left
	turn_head_right
	step_end

.mon_walk_away_1
	step_down
	step_right
	step_down
	step_down
	step_down
	step_left
	step_end

.mon_walk_away_2
	rept 7
		step_left
	endr
	step_end

PhloxLabF2ElectricPanel:
	checkevent EVENT_PHLOX_LAB_POKEMON_DOOR_5
	sif true
		jumptext .textfried
	jumptext .text

.text
	ctxt "È un pannello"
	line "elettrico."

	para "Sembra complicato."

	para "Che serva ad"
	line "aprire la porta?"
	done

.textfried
	ctxt "È un pannello"
	line "elettrico."

	para "Sembra bruciato."

	para "Ne esce un filo"
	line "di fumo<...>"
	done

PhloxLabF2Trainer1:
	trainer EVENT_PHLOX_LAB_F2_TRAINER_1, SCIENTIST, 8, .before_battle_text, .battle_won_text

	ctxt "Smontare dei veri"
	line "#mon pezzo per"
	para "pezzo è un vero"
	line "spasso! Prova!"
	done

.before_battle_text
	ctxt "Questo non è il"
	line "mio mondo, ma va"
	cont "bene così<...>"

	para "Sono l'ingegnere"
	line "inverso del mondo!"
	cont "Come si sa."
	done

.battle_won_text
	ctxt "Ora mi tocca"
	line "smontare le tue"
	cont "capacità!"
	done

PhloxLabF2Trainer2:
	trainer EVENT_PHLOX_LAB_F2_TRAINER_2, SCIENTIST, 9, .before_battle_text, .battle_won_text

	ctxt "Serve una vita per"
	line "farsi una buona"
	cont "reputazione."

	para "E un attimo per"
	line "distruggerla."
	done

.before_battle_text
	ctxt "Se vinci tu, la"
	line "mia carriera è"
	cont "finita per sempre!"
	done

.battle_won_text
	ctxt "Tutte le speranze,"
	line "tutti i sogni<...>"
	para "alla fine non"
	line "valgono niente."
	done

PhloxLabF2PaletteGreen:
	trainer EVENT_PHLOX_LAB_F2_GREEN_PALETTE, PATROLLER, 18, .before_battle_text, .battle_won_text

	ctxt "Vai pure."

	para "Pensa a chi stai"
	line "facendo del male."
	done

.before_battle_text
	ctxt "Ora basta!"

	para "Dimmi."

	para "Qual è il tuo"
	line "scopo nella vita?"

	para "Il mio è la"
	line "stabilità, per una"
	cont "volta nella vita."

	para "E tu stai cercando"
	line "di portarmi via"
	cont "tutto questo."

	para "Credi m'importi"
	line "se non è etico,"
	cont "eh?"

	para "In tutto il mondo"
	line "si fanno cose poco"
	cont "etiche per vivere."

	para "Quando gli avidi"
	line "vorranno il nostro"
	para "prodotto per"
	line "vincere le lotte"
	cont "#mon<...>"

	para "avrò tutti i soldi"
	line "che servono per"
	para "ottenere ciò che"
	line "ho sempre voluto."

	para "Tu non andrai"
	line "oltre."
	done

.battle_won_text
	ctxt "Che ostinazione!"

	para "Vuoi sempre fare"
	line "la cosa giusta,"
	cont "vero?"

	para "Ma sai una cosa?"

	para "Al resto del mondo"
	line "dei tuoi bisogni"
	cont "non importa."

	para "Dare non ti porta"
	line "da nessuna parte."

	para "Prendere è l'unico"
	line "modo di stare al"
	cont "mondo, oggi."
	done

PhloxLabJournal_4:
	jumptext .text

.text
	ctxt "22 ago 1987"
	line "Come temevo, la"
	para "clonazione e gli"
	line "esperimenti sui"
	para "#mon sono stati"
	line "vietati."

	para "Non ci resterà che"
	line "chiudere tutto."
	done

PhloxLabJournal_5:
	jumptext .text

.text
	ctxt "5 nov 1988"
	line "Ci ha contattato"
	para "un nuovo cliente,"
	line "interessato a"
	para "operare fuori"
	line "dalla legge."

	para "Finanzierà un"
	line "nuovo laboratorio."

	para "Sposteremo tutte"
	line "le attrezzature lì"
	para "appena l'edificio"
	line "nuovo sarà"
	cont "completato."
	done

PhloxLabJournal_6:
	jumptext .text

.text
	ctxt "2 gen 1990"
	line "Il nuovo edificio"
	cont "è pronto."

	para "Il trasloco delle"
	line "attrezzature da"
	para "Laurel Forest a"
	line "Phlox Town è in"
	cont "corso."

	para "Il benefattore"
	line "vuole riprendere"
	cont "subito i lavori."
	done

PhloxLabJournal_7:
	jumptext .text

.text
	ctxt "12 ott 1991"
	line "Nuovo personale"
	para "arrivato dalla"
	line "Devon SpA."

	para "Erano stati"
	line "espulsi perché"
	para "studiavano ibridi"
	line "di DNA tra specie."

	para "Hanno rubato i"
	line "progetti di una"
	para "macchina in più"
	line "utile a potenziare"
	para "i nostri"
	line "esperimenti."
	done

PhloxLabJournal_8:
	jumptext .text

.text
	ctxt "8 apr 1992"
	line "Il benefattore ha"
	para "mandato diversi"
	line "soggetti, come"
	cont "richiesto."

	para "Prenderemo anche"
	line "i loro #mon per"
	cont "altri test."
	done

PhloxLabJournal_9:
	jumptext .text

.text
	ctxt "22 lug 1994"
	line "Primo invio di"
	para "#mon potenziati"
	line "a Kanto."

	para "Il benefattore è"
	line "molto contento, ma"
	para "nota che gli"
	line "esperimenti di"
	para "origine Devon sono"
	line "più deboli e meno"
	cont "inclini a lottare."

	para "Servono altre"
	line "ricerche."
	done

PhloxLabJournal_10:
	jumptext .text

.text
	ctxt "19 mag 1995"
	line "Voci da Kanto:"
	para "uno scienziato"
	line "ignoto avrebbe"
	cont "ciò che cerchiamo."

	para "Inviato il n. 09"
	line "a indagare."

	para "Ritirerà anche"
	line "nuovi soggetti dal"
	para "benefattore a"
	line "Zafferanopoli."
	done

PhloxLabJournal_11:
	jumptext .text

.text
	ctxt "7 feb 1996"
	line "Oggi ogni contatto"
	para "col benefattore si"
	line "è interrotto di"
	para "colpo. Motivo"
	line "ignoto."

	para "I fondi per ora"
	line "sono al sicuro."

	para "Ma senza un'altra"
	line "fonte, temo che"
	para "dovremo chiudere"
	line "ancora una"
	cont "volta<...>"
	done

PhloxLabJournal_12:
	jumptext .text

.text
	ctxt "28 mag 1997"
	line "I fondi scarseg-"
	para "giano, trovare"
	line "soggetti è dura,"
	para "i progressi sono"
	line "fermi."

	para "Vendiamo alcuni"
	line "soggetti a un"
	para "nuovo gruppo di"
	line "Hoenn per tirare"
	cont "avanti."

	para "Il mio sogno, di"
	line "nuovo, mi sta"
	cont "sfuggendo."
	done

PhloxLabComputer_1:
	jumptext .text

.text
	ctxt "C'è qualcosa in"
	line "esecuzione."

	para "Evoluzione"
	line "potenziata via"
	cont "onde radio."

	para "Un esperimento sul"
	line "tasso di successo"
	para "dell'evoluzione"
	line "legata al luogo."

	para "<...>"

	para "È troppo complesso"
	line "da capire."
	done

PhloxLabComputer_2:
	jumptext .text

.text
	ctxt "C'è qualcosa in"
	line "esecuzione."

	para "Evoluzione"
	line "potenziata per via"
	cont "geologica."

	para "Un esperimento per"
	line "ricreare l'effetto"
	para "di un'antica"
	line "pietra di Kalos."

	para "<...>"

	para "È troppo complesso"
	line "da capire."
	done

PhloxLabSecretNote:
	ctxt "Qui c'è un foglio"
	line "accartocciato."

	para "<...>"

	para "Mamma, forse non"
	line "ti rivedrò più."

	para "Ti voglio tanto"
	line "bene."
	done

PhloxLab2F_MapEventHeader:: db 0, 0

.Warps: db 2
	warp_def 2, 14, 3, PHLOX_LAB_1F
	warp_def 10, 26, 1, PHLOX_LAB_3F

.CoordEvents: db 0

.BGEvents: db 26
	signpost 3, 2, SIGNPOST_UP, PhloxLabF2Door1
	signpost 3, 6, SIGNPOST_UP, PhloxLabF2Door2
	signpost 3, 10, SIGNPOST_UP, PhloxLabF2Door3
	signpost 3, 19, SIGNPOST_UP, PhloxLabF2Door4
	signpost 3, 23, SIGNPOST_UP, PhloxLabF2Door5
	signpost 3, 27, SIGNPOST_UP, PhloxLabF2Door6
	signpost 15, 17, SIGNPOST_UP, PhloxLabF2ElectricPanel
	signpost  6,  3, SIGNPOST_UP, PhloxLabJournal_4
	signpost  6, 11, SIGNPOST_UP, PhloxLabJournal_5
	signpost  6, 19, SIGNPOST_UP, PhloxLabJournal_6
	signpost  6, 27, SIGNPOST_UP, PhloxLabJournal_7
	signpost 18, 17, SIGNPOST_UP, PhloxLabJournal_8
	signpost 10,  3, SIGNPOST_UP, PhloxLabJournal_9
	signpost 20,  3, SIGNPOST_UP, PhloxLabJournal_10
	signpost 16, 27, SIGNPOST_UP, PhloxLabJournal_11
	signpost 24, 21, SIGNPOST_UP, PhloxLabJournal_12
	signpost  6,  7, SIGNPOST_UP, PhloxLabComputer_1
	signpost  6, 23, SIGNPOST_UP, PhloxLabComputer_2
	signpost  1, 23, SIGNPOST_TEXT, PhloxLabSecretNote
	signpost  1, 12, SIGNPOST_READ, PhloxLabHiddenItem_1
	signpost  1,  4, SIGNPOST_JUMPSTD, trashcan
	signpost  1,  8, SIGNPOST_JUMPSTD, trashcan
	signpost  1, 19, SIGNPOST_JUMPSTD, trashcan
	signpost  1, 27, SIGNPOST_JUMPSTD, trashcan
	signpost 15, 27, SIGNPOST_JUMPSTD, trashcan
	signpost  9, 23, SIGNPOST_JUMPSTD, trashcan

.ObjectEvents: db 15
	person_event SPRITE_POKE_BALL, 22, 27, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_CARD_1, EVENT_PHLOX_F2_CARDKEY_1
	person_event SPRITE_POKE_BALL, 25, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_CARD_2, EVENT_PHLOX_F2_CARDKEY_2
	person_event SPRITE_POKE_BALL, 1, 25, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_CARD_3, EVENT_PHLOX_F2_CARDKEY_3
	person_event SPRITE_POKE_BALL, 11, 8, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_CARD_4, EVENT_PHLOX_F2_CARDKEY_4
	person_event SPRITE_POKE_BALL, 19, 10, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_CARD_5, EVENT_PHLOX_F2_CARDKEY_5
	person_event SPRITE_POKE_BALL, 25, 15, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_CARD_6, EVENT_PHLOX_F2_CARDKEY_6
	person_event SPRITE_HITMONCHAN,  1,  3, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_PHLOX_LAB_POKEMON_DOOR_1
	person_event SPRITE_GLACEON, 1, 7, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_PHLOX_LAB_POKEMON_DOOR_2
	person_event SPRITE_BLASTOISE, 1, 11, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_PHLOX_LAB_POKEMON_DOOR_3
	person_event SPRITE_MAGMORTAR, 1, 18, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_PHLOX_LAB_POKEMON_DOOR_4
	person_event SPRITE_AMPHAROS, 1, 22, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_PHLOX_LAB_POKEMON_DOOR_5
	person_event SPRITE_MILOTIC, 1, 26, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_PHLOX_LAB_POKEMON_DOOR_6
	person_event SPRITE_SCIENTIST, 16, 10, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, PhloxLabF2Trainer1, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 22, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, PhloxLabF2Trainer2, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_PALETTE_PATROLLER, 19, 23, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 4, PhloxLabF2PaletteGreen, EVENT_PHLOX_LAB_CEO
