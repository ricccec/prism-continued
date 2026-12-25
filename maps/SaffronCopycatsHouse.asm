SaffronCopycatsHouse_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaffronCopycatsHousePikachuDoll:
	ctxt "È una bambola"
	line "Pikachu!"
	done

SaffronCopycatsHouseGengarDoll:
	ctxt "È una bambola"
	line "Gengar!"
	done

SaffronCopycatsHouseCaterpieDoll:
	ctxt "È una bambola"
	line "Caterpie!"
	done

SaffronCopycatsHouseLarvitarDoll:
	ctxt "È una bambola"
	line "Larvitar!"

	para "Ah, che ricordi<...>"
	done

SaffronCopycat:
	ctxt "Ciao!"

	para "Mi chiamano"
	line "Imitatrice."

	para "Ormai non imito"
	line "più tanta gente,"
	para "ma colleziono"
	line "bambole #mon!"
	done

SaffronCopycatsHouse_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 4
	warp_def $7, $2, 4, SAFFRON_CITY
	warp_def $7, $3, 4, SAFFRON_CITY
	warp_def $0, $2, 4, SAFFRON_COPYCATS_HOUSE
	warp_def $e, $3, 3, SAFFRON_COPYCATS_HOUSE

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4	; FIXME
	person_event SPRITE_LASS, 3, 2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SaffronCopycat, -1
	person_event SPRITE_PIKACHU, 15, 2, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXT, 0, SaffronCopycatsHousePikachuDoll, -1
	person_event SPRITE_GENGAR, 15, 6, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXT, 0, SaffronCopycatsHouseGengarDoll, -1
	person_event SPRITE_CATERPIE, 15, 7, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXT, 0, SaffronCopycatsHouseCaterpieDoll, -1
	person_event SPRITE_LARVITAR, 19, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXT, 0, SaffronCopycatsHouseLarvitarDoll, -1
