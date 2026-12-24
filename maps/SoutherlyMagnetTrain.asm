SoutherlyMagnetTrain_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SoutherlyMagnetTrainEmployee:
	opentext
	writetext .greeting
	checkevent EVENT_REGISTERED_SOUTHERLY
	sif false, then
		writetext .branch_line_open
		setevent EVENT_REGISTERED_SOUTHERLY
	sendif
	writetext .want_to_travel
	yesorno
	closetext
	sif false
		end
	special FadeOutPalettes
	playwaitsfx SFX_WING_ATTACK
	playwaitsfx SFX_TRAIN_ARRIVED
	warp TORENIA_MAGNET_TRAIN, 1, 14
	end

.greeting
	ctxt "Salve!"
	sdone

.branch_line_open
	ctxt "Abbiamo appena"
	line "aperto la nuova"
	cont "linea."

	para "Ora puoi tornare"
	line "a Naljo in un"
	cont "lampo!"

	para "Ricorda: dovrai"
	line "cambiare a"
	para "Torenia per le"
	line "altre"
	cont "destinazioni."
	sdone

.want_to_travel
	ctxt "Vuoi viaggiare"
	line "sulla nostra"
	para "nuova linea per"
	line "Naljo?"
	sdone

SoutherlyMagnetTrainNPC:
	ctxt "Il nostro governo"
	line "ha negoziato il"
	para "collegamento di"
	line "Tunod alla rete"
	cont "del Magnetotreno."

	para "Ci sono voluti"
	line "anni per scavare"
	para "il tunnel sotto"
	line "l'oceano."

	para "All'aeroporto non"
	line "ha fatto piacere"
	para "dividere"
	line "l'edificio con un"
	cont "concorrente."

	para "Io?"

	para "Penso che dimostri"
	line "quanto teniamo"
	para "all'ambiente."

	para "A differenza di"
	line "Naljo, noi la"
	para "natura la"
	line "rispettiamo, non"
	cont "la abbattiamo."
	done

SoutherlyMagnetTrain_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $11, $8, 3, SOUTHERLY_AIRPORT
	warp_def $11, $9, 4, SOUTHERLY_AIRPORT

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 2
	person_event SPRITE_OFFICER, 9, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, SoutherlyMagnetTrainEmployee, -1
	person_event SPRITE_PICNICKER, 14, 6, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyMagnetTrainNPC, -1
