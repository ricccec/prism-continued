Route77Jewelers_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route77JewelersRecipeBook:
	ctxt "Ricette per creare"
	line "anelli:"

	para "Anello Erba:"

	para "1 Pietrafoglia,"
	line "25 cenere."

	para "Anello Fuoco:"

	para "1 Pietrafocaia,"
	line "25 cenere."

	para "Anello Acqua:"

	para "1 Pietraidrica,"
	line "50 cenere."

	para "Anello Tuono:"

	para "2 Pietratuono,"
	line "50 cenere."

	para "AnelloBrillo:"

	para "3 Pietrabrillo"
	line "e 75 cenere."

	para "Anello Alba:"

	para "3 Pietralbore,"
	line "75 cenere."

	para "Anello Nero:"

	para "3 Neropietra,"
	line "100 cenere."

	para "Anello Luna:"

	para "3 Pietralunare,"
	line "100 cenere."
	done

Route77JewelersExplanationNPC:
	ctxt "Creare anelli può"
	line "essere complicato."

	para "Ogni tentativo"
	line "costa una o più"
	para "pietre elementali"
	line "e della cenere."

	para "Raccogli cenere"
	line "fondendo carbone"
	para "o passeggiando"
	line "per le Caverne"
	cont "Firelight."

	para "Al livello 1 crei"
	line "solo Anelli Erba;"
	para "ma salendo di"
	line "livello potrai"
	para "creare altri"
	line "anelli."

	para "Gli anelli sono"
	line "sette, e ognuno"
	para "aiuta i #mon in"
	line "un modo diverso"
	cont "in lotta!"

	para "Oppure puoi"
	line "produrne in serie"
	para "e venderli per"
	line "guadagnarci."

	para "In ogni caso, gli"
	line "anelli possono"
	para "mandarti in"
	line "rovina, ma con"
	para "costanza si può"
	line "anche andare in"
	cont "attivo."
	done

Route77JewelersJeweler:
	farjump JewelingScript

Route77JewelersSootSackDude:
	checkevent EVENT_GIVEN_SOOT_SACK
	sif true
		jumptextfaceplayer .already_gave_soot_sack_text
	opentext
	faceplayer
	writetext .before_giving_soot_sack_text
	verbosegiveitem SOOT_SACK, 1
	setevent EVENT_GIVEN_SOOT_SACK
	closetextend

.before_giving_soot_sack_text
	ctxt "Buffo."

	para "Fare anelli senza"
	line "una Sacca Cenere."

	para "Beh, ne ho una di"
	line "scorta: prendila"
	cont "pure."
	sdone

.already_gave_soot_sack_text
	ctxt "Riempila di cenere"
	line "passeggiando per"
	para "le Caverne"
	line "Firelight o"
	cont "fondendo carbone!"
	done

Route77Jewelers_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $7, $3, 2, ROUTE_77
	warp_def $7, $4, 2, ROUTE_77

	;xy triggers
	db 0

	;signposts
	db 2
	signpost 4, 7, SIGNPOST_TEXT, Route77JewelersRecipeBook
	signpost 4, 8, SIGNPOST_TEXT, Route77JewelersRecipeBook

	;people-events
	db 3
	person_event SPRITE_ROCKER, 3, 5, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 8 + PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, Route77JewelersJeweler, -1
	person_event SPRITE_ROCKER, 2, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, Route77JewelersSootSackDude, -1
	person_event SPRITE_ROCKER, 7, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, Route77JewelersExplanationNPC, -1
