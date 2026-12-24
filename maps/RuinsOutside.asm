RuinsOutside_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RuinsOutsideNPC:
	ctxt "Nelle Rovine Naljo"
	line "ci sono parecchie"
	cont "buche nascoste."

	para "Puoi saltare le"
	line "buche per"
	para "raggiungere nuove"
	line "aree, e puoi"
	para "saltare anche"
	line "quelle non ancora"
	cont "scoperte."

	para "Questo nel caso tu"
	line "voglia andare coi"
	cont "piedi di piombo."
	done

RuinsOutsideArchaeologist:
	faceplayer
	opentext
	checkitem PRISM_JEWEL
	sif true, then
		writetext .got_prism_jewel_text
		playwaitsfx SFX_DEX_FANFARE_50_79
		takeitem PRISM_JEWEL, 1
		giveitem FAKE_ID, 1
		writetext .received_fake_ID_text
		setevent EVENT_GOT_FAKE_ID
		special Special_BattleTowerFade
		disappear 2
		special Special_FadeInQuickly
		playwaitsfx SFX_EXIT_BUILDING
		reloadmap
		end
	sendif
	checkitem RED_JEWEL
	sif true
.got_any_jewel
		jumptext .wrong_jewel_text
	checkitem BLUE_JEWEL
	iftrue .got_any_jewel
	checkitem BROWN_JEWEL
	iftrue .got_any_jewel
	checkitem WHITE_JEWEL
	iftrue .got_any_jewel
	jumptext .introduction_text

.introduction_text
	ctxt "Salve, salve,"
	line "salveee!"

	para "Sono uno stimato"
	line "archeologo!"

	para "Naljo ha una"
	line "storia davvero"
	cont "affascinante."

	para "Lo sapevi?"

	para "Queste rovine un"
	line "tempo erano un"
	cont "tempio."

	para "Tutta Naljo veniva"
	line "qui a venerare i"
	para "quattro Guardiani,"
	line "ma ora è in"
	para "rovina perché non"
	line "lo usa più"
	cont "nessuno."

	para "Se mi porti"
	line "qualcosa di"
	para "davvero notevole"
	line "da lì dentro,"
	para "forse ti darò una"
	line "ricompensa."
	done

.wrong_jewel_text
	ctxt "Sì, sì, le gemme"
	line "sanno essere<...>"
	para "interessanti, ma"
	line "queste non mi"
	cont "dicono niente."

	para "Solo se trovi una"
	line "gemma davvero"
	para "affascinante ti"
	line "ricompenserò."
	done

.got_prism_jewel_text
	ctxt "Santo cielo!"

	para "Mai vista in vita"
	line "mia una tale"
	cont "bellezza!"

	para "Ti prego<...> prendi"
	line "questo."

	para "Con questa, non mi"
	line "serve più."

	para "L'uomo ti ha dato"
	line "un ID Falso!"
	done

.received_fake_ID_text
	ctxt "Agli occhi di"
	line "tutti, ora sei di"
	para "Naljo a tutti gli"
	line "effetti."

	para "Mi è servito per"
	line "restare nella"
	para "regione sfuggendo"
	line "a certa gente che"
	para "dice di voler"
	line "distruggere il"
	para "passato di questa"
	line "terra."

	para "Ma ora, alfine, la"
	line "Gemma Prism è"
	para "nelle mie mani e"
	line "posso tornare a"
	cont "casa!"

	para "Addio!"
	done

RuinsOutside_MapEventHeader:: db 0, 0

.Warps: db 6
	warp_def 17, 54, 2, RUINS_ENTRY
	warp_def 17, 55, 2, RUINS_ENTRY
	warp_def 5, 30, 1, RUINS_F1
	warp_def 17, 6, 4, CLATHRITE_1F
	warp_def 17, 7, 4, CLATHRITE_1F
	warp_def 5, 31, 2, RUINS_F1

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 3
	person_event SPRITE_POKEFAN_M, 9, 6, SPRITEMOVEDATA_WANDER, 3, 3, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, RuinsOutsideArchaeologist, EVENT_GOT_FAKE_ID
	person_event SPRITE_FISHER, 12, 46, SPRITEMOVEDATA_WANDER, 3, 3, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, RuinsOutsideNPC, -1
	person_event SPRITE_POKE_BALL,  2, 53, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, LIGHT_CLAY, EVENT_RUINS_OUTSIDE_ITEM_LIGHT_CLAY
