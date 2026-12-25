HeathGymUnderground_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HeathGymUndergroundInstructionsGuy:
	ctxt "Ah!"

	para "La lava sembrerà"
	line "inutile a molti,"
	para "ma per me è una"
	line "miniera di soldi!"

	para "Usa la lava per"
	line "fondere i"
	para "Minerali che hai"
	line "scavato."

	para "O per ridurre il"
	line "Carbone in"
	cont "cenere."

	para "Ma assicurati di"
	line "avere il Sacco"
	para "Cenere prima di"
	line "metterci il"
	cont "Carbone!"

	para "Ah, e ti servirà"
	line "un PortaMineral"
	para "per conservare i"
	line "Minerali fusi."

	para "Parla col mio"
	line "venditore laggiù"
	para "per riceverne"
	line "uno."
	done

HeathGymUndergroundOreBuyer:
	faceplayer
	checkevent EVENT_RECEIVED_ORE_CASE
	sif true, then
		callasmf CalculateTotalWorthOfOres
		sif false
			jumptext .no_ores_text
		opentext
		writetext .want_to_sell_ores_text
		yesorno
		sif false, then
			jumptext .refused_text
		selse
			loadarray wTotalOrePrices, 0
			cmdwitharrayargs
			db givemoney_command, %10, 0, 0
			endcmdwitharrayargs
			callasm .ClearOreCaseInventory
			killsfx
			playwaitsfx SFX_TRANSACTION
			jumptext .sold_ores_text
		sendif
	sendif
	opentext
	writetext .introduction_text
	verbosegiveitem ORE_CASE
	sif false
		closetextend
	setevent EVENT_RECEIVED_ORE_CASE
	endtext

.ClearOreCaseInventory
	ld hl, wOreCaseInventory
	ld bc, 10
	xor a
	jp ByteFill

.introduction_text
	ctxt "Ehehe<...>"

	para "Puoi vendermi i"
	line "tuoi Minerali per"
	cont "un bel gruzzolo."

	para "Prendi questo"
	line "PortaMineral: ci"
	para "conserverai i"
	line "Minerali che"
	cont "fondi."
	prompt

.want_to_sell_ores_text
	ctxt "Ah, vuoi vendermi"
	line "dei Minerali?"

	para "Hmm<...>"

	para "I tuoi Minerali"
	line "valgono in tutto"
	cont "¥@"
	deciram wTotalOrePrices, 3, 7
	ctxt "."

	para "Me li vendi?"
	done

.sold_ores_text
	ctxt "Molto bene. In"
	line "cambio dei tuoi"
	para "Minerali, ecco i"
	line "tuoi ¥@"
	deciram wTotalOrePrices, 3, 7
	text "."
	done

.refused_text
	ctxt "Molto bene. Torna"
	line "pure quando vuoi"
	para "vendere qualche"
	line "Minerale."
	done

.no_ores_text
	ctxt "Come? Non hai"
	line "Minerali nel"
	cont "PortaMineral."

	para "Prima fondi"
	line "qualche Minerale,"
	para "poi torna da me"
	line "per venderli."
	done

HeathGymUnderground_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $11, $5, 3, HEATH_GYM_UNDERGROUND
	warp_def $13, $7, 3, HEATH_GYM_HOUSE
	warp_def $b, $3, 1, HEATH_GYM_UNDERGROUND

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_BLACK_BELT, 2, 2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PLAYER, PERSONTYPE_TEXTFP, 0, HeathGymUndergroundInstructionsGuy, -1
	person_event SPRITE_GRAMPS, 2, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_ORANGE, PERSONTYPE_SCRIPT, 0, HeathGymUndergroundOreBuyer, -1
