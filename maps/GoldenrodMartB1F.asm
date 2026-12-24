GoldenrodMartB1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

GoldenrodMartB1F_Rival:
	faceplayer
	opentext
	playmusic MUSIC_RIVAL_ENCOUNTER
	checkevent EVENT_RIVAL_GOLDENROD_BASEMENT
	sif false, then
		writetext .before_battle_text
		winlosstext .defeated_text, 0
		setlasttalked 255
		writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
		loadtrainer RIVAL1, 6
		startbattle
		reloadmapafterbattle
		playmapmusic
		playmusic MUSIC_RIVAL_ENCOUNTER
		opentext
		setevent EVENT_RIVAL_GOLDENROD_BASEMENT
		writetext .give_TM_text
		waitbutton
		givetm TM_THIEF + RECEIVED_TM
		opentext
		writetext .after_TM_text
	selse
		writetext .after_battle_text
	sendif
	playmusic MUSIC_UNION_CAVE
	closetextend

.before_battle_text
	ctxt "Oh, come butta?"

	para "Ho fatto di"
	line "questo scantinato"
	cont "il mio rifugio."

	para "Nessuno scende"
	line "qui da anni."

	para "La gente mi vuole"
	line "dietro le sbarre"
	para "per sempre, ma"
	line "sappiamo che ciò"
	para "peggiorerebbe la"
	line "mia testa."

	para "Quando mi"
	line "rilasceranno,"
	para "troveranno un"
	line "motivo per"
	para "sbattermi di"
	line "nuovo in cella."

	para "Questo posto è"
	line "perfetto per"
	para "nascondersi dalla"
	line "polizia di Naljo,"
	para "e non credo che"
	line "in Johto mi"
	cont "conoscano."

	para "Posso ripartire"
	line "con un nuovo"
	cont "nome."

	para "Se non mi credi,"
	line "guarda come"
	para "tratto ora i"
	line "miei #mon."
	done

.defeated_text
	ctxt "Non posso"
	line "pentirmene; devo"
	para "solo raccogliere"
	line "i pezzi."
	done

.give_TM_text
	ctxt "Questa MT non mi"
	line "serve proprio"
	cont "più."

	para "Magari a te"
	line "tornerà utile."
	done

.after_TM_text
	ctxt "Se il mio piccolo"
	line "Charmander" ; FIXME: wot? Shouldn't it be Bagon? UPDATE: I assume he refers to a Charmander he ditched
	cont "potesse vedermi"
	cont "ora<...>"

	para "Spero non pensi"
	line "che sia stata"
	cont "colpa sua."

	para "La colpa era mia."

	para "La vita è"
	line "ingiusta, ma non"
	para "dovevo fare ciò"
	line "che ho fatto."
	sdone

.after_battle_text
	ctxt "Posso fare solo"
	line "fino a un certo"
	cont "punto<...>"

	para "In molti non mi"
	line "perdoneranno mai,"
	para "ma è"
	line "comprensibile."
	sdone

GoldenrodMartB1F_MapEventHeader:: db 0, 0

.Warps
	db 1
	warp_def 2, 17, 3, GOLDENROD_STORAGE

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_SILVER, 15, 11, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, GoldenrodMartB1F_Rival, -1
	person_event SPRITE_POKE_BALL, 2, 5, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, DUSK_RING, EVENT_GOLDENROD_MART_BASEMENT_ITEM_DUSK_RING
	person_event SPRITE_POKE_BALL, 15, 17, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_POISON_JAB, 0, EVENT_GOLDENROD_MART_BASEMENT_TM_POISON_JAB
