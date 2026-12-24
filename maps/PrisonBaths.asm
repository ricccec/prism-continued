PrisonBaths_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PrisonBathsHiddenItem:
	dw EVENT_PRISON_BATHS_HIDDENITEM_CAGE_KEY
	db CAGE_KEY

PrisonBathsNPC:
	ctxt "In bagno la gente"
	line "perde sempre roba."

	para "Se cerchi qualco-"
	line "sa, conviene guar-"
	para "dare dentro le"
	line "vasche."
	done

PrisonBathsCigaretteGuy:
	faceplayer
	opentext
	checkevent EVENT_PRISON_BATHS_METAL_COAT
	sif true
		jumptext .already_got_metal_coat_text
	writetext .intro_text
	yesorno
	sif false
		jumptext .said_no_text
	checkitem CIGARETTE
	sif false
		jumptext .no_cigarette_text
	verbosegiveitem METAL_COAT, 1
	waitbutton
	sif false
		jumptext .no_room_text
	takeitem CIGARETTE, 1
	setevent EVENT_PRISON_BATHS_METAL_COAT
	jumptext .gave_cigarette_text

.already_got_metal_coat_text
	ctxt "Sono nel paese del"
	line "gusto<...>"
	done

.intro_text
	ctxt "Ehi, dici che"
	line "potresti portarmi"
	para "di nascosto una"
	line "cosa dal Market?"

	para "Mi servirebbe"
	line "una Sigaretta."

	para "Prometto che ne"
	line "varrà la pena,"
	cont "fidati<...>"
	done

.said_no_text
	ctxt "Dai, per favore,"
	line "ti supplico!"
	done

.no_cigarette_text
	ctxt "Basta andare al"
	line "Market. Costa solo"
	cont "¥1000."
	done

.gave_cigarette_text
	ctxt "Grazie mille,"
	line "amico."

	para "Ho trovato questa"
	line "nelle celle giù."

	para "Qui dentro non mi"
	line "serve a niente."
	done

.no_room_text
	ctxt "Eh, come? Non hai"
	line "spazio per"
	cont "prenderla."

	para "Non posso accetta-"
	line "re il favore senza"
	para "ricambiare. Porta"
	line "sfortuna."
	done

PrisonBaths_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $8, $13, 8, PRISON_F1
	warp_def $9, $13, 9, PRISON_F1

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 6, 12, SIGNPOST_ITEM, PrisonBathsHiddenItem

	;people-events
	db 2
	person_event SPRITE_SAILOR, 10, 14, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, PrisonBathsNPC, -1
	person_event SPRITE_DELINQUENTM, 6, 8, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PrisonBathsCigaretteGuy, -1
