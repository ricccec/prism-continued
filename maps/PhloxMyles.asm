PhloxMyles_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

PhloxMylesNewspaperArticle:
	ctxt "Uomo trova uomo"
	line "in una grotta:"

	para "Oggi, nella remota"
	line "Phlox Town, un"
	para "uomo è stato"
	line "trovato in una"
	cont "grotta."

	para "L'uomo soffriva di"
	line "amnesia."

	para "L'altro uomo ci ha"
	line "chiesto di scrive-"
	cont "re questo pezzo."

	para "Stanno tutti bene."

	para "Fine."
	done

PhloxMylesMyles:
	faceplayer
	opentext
	writetext .opening_text
	yesorno
	sif !=, 1
		closetextend
	jumptext .tale

.opening_text
	ctxt "Oh, salve!"

	para "Un altro gran fan"
	line "che ha sentito la"
	cont "mia storia fanta-"
	para "stica, che echeg-"
	line "gia in tutta la"
	cont "regione di Naljo."

	para "Ebbene, stanco"
	line "viandante, non"
	para "temere più: mi hai"
	line "trovato!"

	para "Myles il Grande!"

	para "Lascia che allevi"
	line "i tuoi muscoli"
	para "doloranti col"
	line "suono della mia"
	para "storia di grande"
	line "eroismo."
	done

.tale
	ctxt "Splendido!"

	para "Ero là."

	para "In marcia nelle"
	line "Acqua Mines,"
	para "appena a nord di"
	line "Phlox Town."

	para "La grotta era"
	line "umida, l'aria"
	para "fredda, ma avanzai"
	line "impavido nel buio"
	para "di quell'enorme"
	line "caverna."

	para "Gli altri evitano"
	line "le Lonely Caverns"
	para "per vili dicerie"
	line "di fantasmi,"
	para "omicidi e altre"
	line "maledizioni."

	para "CHE SCIOCCHI!"

	para "Sciocchi, dico!"

	para "Sciocchi a credere"
	line "a una storia"
	para "esagerata diffusa"
	line "in tutta la"
	cont "regione di Naljo."

	para "Ecco!"

	para "In fondo alla"
	line "grotta buia, udii"
	para "il flebile pianto"
	line "di un agnello"
	para "separato dal suo"
	line "pastore."

	para "Spaurito, timido,"
	line "tutto solo<...>"

	para "Così io, Myles il"
	line "Grande, come uno"
	cont "Zubat cieco,"
	para "attraversai il"
	line "buio della grotta"
	para "guidato dal solo"
	line "udito, finché non"
	para "giunsi fino a"
	line "lui!"

	para "Era un giovane"
	line "viandante perduto,"
	para "rimasto lì per"
	line "mesi, molto"
	para "probabilmente,"
	line "secondo il mio"
	cont "parere da esperto."

	para "L'uomo giaceva lì,"
	line "in silenzio,"
	cont "raggomitolato."

	para "Accettava quel suo"
	line "<``>richiamo di mor-"
	cont "te<''>, ma io urlai!"

	para "Ferocemente:"

	para "GIAMMAI!, e lo"
	line "portai fuori dalla"
	cont "grotta da solo."

	para "Ci hanno perfino"
	line "scritto un artico-"
	para "lo sul quotidiano,"
	line "e da allora la mia"
	para "leggenda è nota,"
	line "anzi notabile,"
	cont "notabilissima!"

	para "Mi spiace per il"
	line "giovanotto che ho"
	para "strappato alle"
	line "fauci dei famelici"
	para "cani della morte,"
	line "perché pareva"
	para "colpito da una"
	line "grave forma di"
	cont "amnesia."

	para "Nessun ricordo di"
	line "prima della grot-"
	para "ta, e niente fami-"
	line "glia in paese."

	para "Ogni tanto vaga"
	line "ancora per quelle"
	para "grotte per cercare"
	line "di ricordare, e da"
	para "fiero salvatore"
	line "suo, io spero che"
	cont "ci riesca."

	para "Se dipendesse da"
	line "me, quel povero"
	para "giovane ricorde-"
	line "rebbe ogni minimo"
	para "dettaglio, fino al"
	line "colore del suo"
	para "primo pannolino;"
	line "ma ahimè, da eroe,"
	para "anche io ho i miei"
	line "limiti."

	para "Magari potresti"
	line "parlargli?"

	para "E se vuoi legger-"
	line "lo, l'articolo che"
	para "ha rivelato il mio"
	line "eroismo alla"
	para "regione di Naljo è"
	line "incorniciato sul"
	para "muro qui dietro"
	line "di me."

	para "Leggilo prima di"
	line "andare, ti prego."
	done

PhloxMyles_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $7, $2, 6, PHLOX_TOWN
	warp_def $7, $3, 6, PHLOX_TOWN

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 0, 3, SIGNPOST_TEXT, PhloxMylesNewspaperArticle

	;people-events
	db 1
	person_event SPRITE_POKEFAN_M, 3, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, PhloxMylesMyles, -1
