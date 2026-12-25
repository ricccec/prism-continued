DreamNewBark_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

DreamNewBarkNPC:
	faceplayer
	opentext
	writetext .main_text
	playsound SFX_PERISH_SONG
	setevent EVENT_HAUNTED_FOREST_GENGAR
	warp HAUNTED_MANSION, 49, 24
	jumptext .gengar_text

.main_text
	ctxt "Salve."

	para "Cosa?"

	para "No, non sono un"
	line "Palette Patroller."

	para "Anzi, non esisto"
	line "nemmeno!"

	para "Stai solo facendo"
	line "un sogno lucido."

	para "Il tuo inconscio"
	line "mi ha creato pochi"
	cont "minuti fa."

	para "<...>"

	para "Che ruolo ho nel"
	line "tuo sogno<...>?"

	para "Beh<...> conosci i"
	line "problemi che"
	para "affliggono la"
	line "regione nota come"
	cont "Naljo?"

	para "Tu, con i tuoi"
	line "#mon, hai il"
	para "potere di ridare"
	line "a questa nazione"
	para "parte della sua"
	line "gloria passata."

	para "<...>"

	para "Come lo so?"

	para "Mi hai creato tu,"
	line "quindi<...>"

	para "Non lo sai, da"
	line "qualche parte"
	cont "dentro di te?"

	para "La regione da cui"
	line "vieni<...>"

	para "È senza problemi,"
	line "giusto?"

	para "Anche Naljo un"
	line "tempo era così:"
	cont "senza problemi."

	para "<...>"

	para "Cos'è successo?"

	para "Corruzione."

	para "Avidità."

	para "Depressione."

	para "<...>"

	para "Più nel dettaglio?"

	para "Ma è tutto ciò che"
	line "sai. Me l'hai"
	cont "detto tu."

	para "La tua regione"
	line "potrebbe essere la"
	para "prossima, insieme"
	line "a tutte quelle"
	cont "vicine<...>"

	para "<...>"

	para "In che senso"
	line "<``>l'avidità ha"
	cont "rovinato Naljo?<''>"

	para "<...>"

	para "Gengar: Mmmm!"
	line "Che bontà!"

	para "Quanto delizioso"
	line "conflitto da"
	para "queste parti. Mi"
	line "godrò il pasto!"

	para "<...>"

	para "Pare che sarò la"
	line "cena di Gengar."

	para "Non dimenticare"
	line "ciò che ti ho"
	cont "detto."

	para "Puoi rivelarti un"
	line "eroe<...>"

	para "Scoprirai tutto e"
	line "presto arriverai a"
	cont "capirlo."

	para "Fidati di me<...>"

	para "Cioè<...>"

	para "Fidati di te<...>"
	sdone

.gengar_text
	ctxt "-RUTTO-"

	para "Che squisitezza!"

	para "Devo tenere la"
	line "pancia sotto"
	cont "controllo."

	para "Niente più sogni"
	line "per almeno una"
	cont "settimana!"
	done

DreamNewBark_MapEventHeader:: db 0, 0

.Warps
	db 0

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_PALETTE_PATROLLER, 14, 10, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PLAYER + 8, PERSONTYPE_SCRIPT, 0, DreamNewBarkNPC, -1
