HeathInn_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_blackout

.set_blackout:
	blackoutmod HEATH_VILLAGE
	return

HeathInnNPC:
	ctxt "Questo villaggio"
	line "è a conduzione"
	cont "familiare."

	para "Ci vive solo la"
	line "nostra famiglia,"
	para "ed è così da"
	line "secoli ormai."

	para "Mio cugino Rinji"
	line "porta spesso i"
	para "nostri bambini"
	line "nel suo bosco a"
	para "diventare"
	line "Allenatori di"
	cont "#mon."

	para "Mia nonna"
	line "gestisce le"
	para "stanze di questa"
	line "locanda e mio"
	para "fratello manda"
	line "avanti il"
	cont "negozio."
	done

HeathInnAttendant:
	opentext
	special PlaceMoneyTopRight
	writetext .opening_text
	yesorno
	sif false
		jumptext .declined_text
	checkmoney 0, 100
	sif =, 2
		jumptext .not_enough_money_text
	writetext .accepted_text
	special ClearBGPalettes
	writebyte 4
.loop
	playwaitsfx SFX_SNORE
	pause 20
	addvar -1
	iftrue .loop
	special HealParty
	reloadmap
	takemoney 0, 100
	jumptext .after_healing_text

.opening_text
	ctxt "Oh, tu e i tuoi"
	line "#mon sembrate"
	cont "stanchi."

	para "Ti affitto una"
	line "stanza per ¥100."
	done

.declined_text
	ctxt "Oh, va bene. Qui"
	line "le porte sono"
	para "sempre aperte,"
	line "se vuoi."
	done

.accepted_text
	ctxt "Grazie, riposati"
	line "bene!"
	prompt

.after_healing_text
	ctxt "Rieccoti! Spero"
	line "che il soggiorno"
	cont "ti sia piaciuto."
	done

.not_enough_money_text
	ctxt "Temo che il tuo"
	line "portafoglio sia"
	cont "quasi vuoto."
	done

HeathInn_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $9, $9, 5, HEATH_VILLAGE
	warp_def $9, $a, 5, HEATH_VILLAGE

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 1, 14, SIGNPOST_JUMPSTD, magazinebookshelf
	signpost 1, 3, SIGNPOST_JUMPSTD, magazinebookshelf

.ObjectEvents
	db 3
	person_event SPRITE_BLACK_BELT, 6, 11, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HeathInnNPC, -1
	person_event SPRITE_GRANNY, 4, 17, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, HeathInnAttendant, -1
	person_event SPRITE_YOUNGSTER, 4, 1, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_PLAYER, PERSONTYPE_MART, 0, MART_STANDARD, HEATH_STANDARD_MART, -1
