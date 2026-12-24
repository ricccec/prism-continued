RuinsF5_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RuinsF5GrappleHookSpot:
	opentext
	checkitem GRAPPLE_HOOK
	sif false
		jumptext .no_hook_text
	writetext .use_hook_text
	yesorno
	sif true, then
		playwaitsfx SFX_VICEGRIP
		warp RUINS_ROOF, 6, 7
	sendif
	closetextend

.no_hook_text
	ctxt "C'è un buco nel"
	line "soffitto."

	para "Che vista sarebbe,"
	line "se solo si"
	para "potesse salire"
	line "lassù!"
	done

.use_hook_text
	ctxt "Hai un Rampino."

	para "Vuoi usarlo per"
	line "salire in cima?"
	done

RuinsF5Chest:
	opentext
	checkevent EVENT_RUINS_OPENED_CHEST
	sif true
		jumptext .empty_text
	checkitem RED_JEWEL
	sif false
.locked
		jumptext .locked_text
	checkitem BLUE_JEWEL
	iffalse .locked
	checkitem BROWN_JEWEL
	iffalse .locked
	checkitem WHITE_JEWEL
	iffalse .locked
	writetext .placed_jewels_text
	playwaitsfx SFX_WALL_OPEN
	writetext .opened_text
	takeitem RED_JEWEL, 1
	takeitem BLUE_JEWEL, 1
	takeitem BROWN_JEWEL, 1
	takeitem WHITE_JEWEL, 1
	setevent EVENT_RUINS_OPENED_CHEST
	verbosegiveitem PRISM_JEWEL
	endtext

.empty_text
	ctxt "È vuoto."

	para "Strano, vero?"
	done

.locked_text
	ctxt "Il forziere è"
	line "chiuso."

	para "Pare che sul"
	line "davanti ci stiano"
	cont "quattro oggetti."

	para "Che sia questo il"
	line "modo di aprire"
	cont "questo coso?"
	done

.placed_jewels_text
	ctxt "Hai messo tutte e"
	line "quattro le gemme"
	para "nei fori sul"
	line "davanti."

	para "Combaciano alla"
	line "perfezione!"

	para "Il forziere si è"
	line "sbloccato!"
	done

.opened_text
	ctxt "Dentro c'è<...>"

	para "La Gemma Prism!"
	sdone

RuinsF5_PatrollerGreen:
	trainer EVENT_RUINS_F5_PALETTE_GREEN, PATROLLER, 14, .before_battle_text, .battle_won_text

	ctxt "Senti, mi serve lo"
	line "stipendio, sai."

	para "Tutti devono"
	line "campare<...> in"
	cont "qualche modo."
	done

.before_battle_text
	ctxt "La vuoi smettere,"
	line "sì o no?"

	para "Cerchiamo i"
	line "frammenti del"
	cont "Guardiano"
	cont "Tartaruga."

	para "Se li troviamo e"
	line "li consegniamo a"
	para "quegli scienziati"
	line "saremo ricchi!"

	para "Finora abbiamo"
	line "trovato solo"
	para "gemme senza"
	line "valore."

	para "Ma questa non te"
	line "la prendi."
	done

.battle_won_text
	ctxt "Beh, i rifiuti di"
	line "uno sono le"
	para "illusioni di un"
	line "altro."
	done

RuinsF5_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $7, $9, 2, RUINS_F4
	dummy_warp $6, $2

	;xy triggers
	db 0

	;signposts
	db 3
	signpost 6, 2, SIGNPOST_READ, RuinsF5GrappleHookSpot
	signpost 4, 5, SIGNPOST_UP, RuinsF5Chest
	signpost 4, 6, SIGNPOST_UP, RuinsF5Chest

	;people-events
	db 2
	person_event SPRITE_POKE_BALL, 2, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, WHITE_JEWEL, EVENT_RUINS_F5_ITEM_WHITE_JEWEL
	person_event SPRITE_PALETTE_PATROLLER, 4, 8, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 1, RuinsF5_PatrollerGreen, EVENT_RUINS_F5_PALETTE_GREEN
