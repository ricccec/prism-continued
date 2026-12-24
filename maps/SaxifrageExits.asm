SaxifrageExits_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaxifrageExitsNPC1:
	ctxt "Finalmente sono"
	line "fuori da questa"
	cont "cittaccia!"

	para "Ora mi servirebbe"
	line "solo un #mon"
	para "che possa imparare"
	line "Surf!"
	done

SaxifrageExitsNPC2:
	ctxt "Senza un documento"
	line "d'identità, se vai"
	para "verso est ti"
	line "caccerai in un bel"
	cont "guaio."
	done

SaxifrageExits_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 4
	warp_def $5, $3, 6, SAXIFRAGE_ISLAND
	warp_def $5, $11, 4, ROUTE_80
	warp_def $f, $3, 2, ROUTE_79
	warp_def $f, $11, 5, SAXIFRAGE_ISLAND

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_SAILOR, 2, 13, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 3, SaxifrageExitsNPC1, -1
	person_event SPRITE_YOUNGSTER, 12, 10, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 4, SaxifrageExitsNPC2, -1
	person_event SPRITE_POKE_BALL, 3, 5, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_IRON_TAIL, 0, EVENT_SAXIFRAGE_EXITS_TM_IRON_TAIL
	person_event SPRITE_POKE_BALL, 15, 7, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 2, MINING_PICK, EVENT_SAXIFRAGE_EXITS_ITEM_MINING_PICKS
