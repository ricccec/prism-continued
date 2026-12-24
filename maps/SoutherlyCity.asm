SoutherlyCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_SOUTHERLY_CITY
	return

SoutherlyCityGymSign:
	ctxt "Palestra #mon"
	next "Capopalestra:"
	next "Ernest"
	nl   ""
	next "L'uomo dalla"
	next "potenza di fuoco!"
	done

SoutherlyCityBattleBuildingSign:
	ctxt "Palazzo Lotta"
	nl   ""
	next "Metti alla prova"
	next "le tue abilità!"
	done

SoutherlyCityCitySign:
	ctxt "La porta del"
	next "Paradiso!"
	done

SoutherlyCityAirportSign:
	ctxt "Snodo Trasporti"
	nl   ""
	next "Aeroporto &"
	next "Magnetotreno"
	done

SoutherlyCityBridgeBlock:
	faceperson PLAYER, LEFT
	scall SoutherlyCityBridgeGuard
	applymovement PLAYER, .move_away
	end

.move_away
	step_down
	step_end

SoutherlyCityBridgeGuard:
	jumptextfaceplayer .text

.text
	ctxt "Il ponte è in"
	line "costruzione al"
	cont "momento."
	done

SoutherlyCityRunwayGuard:
	ctxt "Questa è la pista"
	line "dell'aeroporto."

	para "Non puoi passare"
	line "senza fare il"
	para "check-in con il"
	line "personale dentro."
	done

SoutherlyCityTeleporter:
	ctxt "La nuova linea del"
	next "Magnetotreno è"
	next "ora aperta!"
	nl   ""
	next "<DOWN> Snodo Trasporti"
	done

SoutherlyCityNPC1:
	ctxt "L'aeroporto ha un"
	line "nuovo aereo!"

	para "Interni ed"
	line "esterni sono a"
	cont "tema #mon!"
	done

SoutherlyCityNPC2:
	ctxt "Ogni volta che"
	line "pensi di aver"
	para "capito la Stamina"
	line "Challenge, ti"
	para "spiazzano con una"
	line "novità!"

	para "Mi alleno da anni"
	line "per batterla!"
	done

SoutherlyCityNPC3:
	ctxt "È dura arrivare"
	line "fino a Naljo."

	para "Spero che prima o"
	line "poi costruiscano"
	cont "un ponte."
	done

SoutherlyCityTyphlosion:
	faceplayer
	opentext
	writetext .text
	cry TYPHLOSION
	endtext

.text
	ctxt "Typhlosion: Groar!"
	done

SoutherlyCityTyphlosionTrainer:
	ctxt "Typhlosion è il"
	line "mio migliore"
	cont "amico!"

	para "Ricordo quando"
	line "era un piccolo e"
	cont "tenero Cyndaquil!"
	done

SoutherlyCity_MapEventHeader:: db 0, 0

.Warps
	db 7
	warp_def $7, $6, 1, SOUTHERLY_HOUSE2
	warp_def $7, $b, 1, SOUTHERLY_HOUSE
	warp_def $7, $16, 1, SOUTHERLY_BATTLE_HOUSE
	warp_def $11, $5, 1, SOUTHERLY_MART
	warp_def $11, $b, 1, SOUTHERLY_GYM
	warp_def $1b, $9, 1, SOUTHERLY_AIRPORT
	warp_def $11, $14, 1, SOUTHERLY_POKECENTER

.CoordEvents
	db 1
	xy_trigger 0, $4, $10, SoutherlyCityBridgeBlock

.BGEvents
	db 5
	signpost 17, 13, SIGNPOST_LOAD, SoutherlyCityGymSign
	signpost  7, 25, SIGNPOST_LOAD, SoutherlyCityBattleBuildingSign
	signpost  7, 15, SIGNPOST_LOAD, SoutherlyCityCitySign
	signpost 27, 13, SIGNPOST_LOAD, SoutherlyCityAirportSign
	signpost 17, 18, SIGNPOST_LOAD, SoutherlyCityTeleporter

.ObjectEvents
	db 7
	person_event SPRITE_LASS, 25, 15, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyCityNPC1, -1
	person_event SPRITE_BLACK_BELT, 8, 24, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyCityNPC2, -1
	person_event SPRITE_FISHER, 28, 23, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SoutherlyCityNPC3, -1
	person_event SPRITE_COOLTRAINER_F, 9, 7, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, SoutherlyCityTyphlosionTrainer, -1
	person_event SPRITE_TYPHLOSION, 9, 8, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SoutherlyCityTyphlosion, -1
	person_event SPRITE_OFFICER, 32,  6, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, SoutherlyCityRunwayGuard, -1
	person_event SPRITE_OFFICER, 4, 17, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, SoutherlyCityBridgeGuard, -1
