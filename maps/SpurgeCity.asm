SpurgeCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_SPURGE_CITY
	return

SpurgeCityCitySign:
	ctxt "La città dove"
	next "tutto può"
	next "succedere!"
	done

SpurgeCityOrphanageSign:
	ctxt "Orfanotrofio"
	done

SpurgeCityCasinoSign:
	ctxt "Casinò di Spurge"
	next "Vinci un sacco di"
	next "soldi qui dentro!"
	done

SpurgeCityIslandSign:
	signpostheader 5
	done

SpurgeCityGymGuard:
	ctxt "Mi hanno detto di"
	line "bloccare la"
	para "Palestra finché"
	line "non torna il"
	cont "Capopalestra."

	para "Mi si stanno"
	line "irrigidendo le"
	cont "gambe."
	done

SpurgeCityNPC1:
	ctxt "Ho da poco"
	line "adottato un"
	cont "#mon"
	cont "dall'orfanotrofio."

	para "Sembra avere"
	line "lividi su tutto"
	cont "il corpo."
	done

SpurgeCityNPC2:
	ctxt "Prima ho sentito"
	line "una forte"
	cont "esplosione: che"
	cont "cos'era?"
	done

SpurgeCityNPC3:
	ctxt "zzz<...>"

	para "Oh, eh, cosa?"

	para "Devo essermi"
	line "addormentato!"

	para "Ho perso le"
	line "chiavi di casa e"
	para "le sto ancora"
	line "cercando."

	para "Ormai da almeno"
	line "mezza giornata."
	done

SpurgeCityNPC4:
	ctxt "Lo sapevi?"

	para "Dieci anni fa"
	line "questa città non"
	cont "esisteva."

	para "Guardala adesso!"

	para "Immaginala fra 20"
	line "anni!"
	done

SpurgeCityNPC5:
	ctxt "Sto solo curando"
	line "il giardino."

	para "Continuano a"
	line "costruire sempre"
	para "più a nord, così"
	line "devo continuare a"
	cont "spostarlo."
	done

SpurgeCitySwiftTMPerson:
	faceplayer
	opentext
	checkevent EVENT_GET_TM39
	sif true
		jumptext .after_TM_text
	writetext .offer_TM_text
	givetm TM_SWIFT + RECEIVED_TM
	setevent EVENT_GET_TM39
	closetextend

.offer_TM_text
	ctxt "Che ci faccio"
	line "qui?"

	para "Beh, se prendi"
	line "questa MT, ti"
	para "spiace farti i"
	line "fatti tuoi?"
	sdone

.after_TM_text
	ctxt "MT39 è Comete!"

	para "Questa mossa non"
	line "sbaglia mai, a"
	para "meno che il"
	line "nemico non usi"
	para "Volo, Fossa o"
	line "Protezione!"
	done

SpurgeCity_MapEventHeader:: db 0, 0

.Warps: db 9
	warp_def 23, 33, 1, SPURGE_POKECENTER
	warp_def 17, 20, 1, APARTMENTS_F1
	warp_def 17, 28, 1, SPURGE_GAME_CORNER
	warp_def 29, 5, 68, MOUND_B3F
	warp_def 23, 5, 1, SPURGE_HOUSE
	warp_def 5, 34, 1, SPURGE_GYM_1F
	warp_def 23, 12, 1, ORPHANAGE
	warp_def 25, 20, 1, SPURGE_MART
	warp_def 29, 6, 68, MOUND_B3F

.CoordEvents: db 0

.BGEvents: db 5
	signpost 25, 31, SIGNPOST_LOAD, SpurgeCityCitySign
	signpost 25, 11, SIGNPOST_LOAD, SpurgeCityOrphanageSign
	signpost 19, 29, SIGNPOST_LOAD, SpurgeCityCasinoSign
	signpost 27,  7, SIGNPOST_LOAD, SpurgeCityIslandSign
	signpost 12, 32, SIGNPOST_JUMPSTD, qrcode, QR_SPURGE

.ObjectEvents: db 7
	person_event SPRITE_SCHOOLBOY, 6, 34, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, SpurgeCityGymGuard, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_LASS, 28, 23, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgeCityNPC1, -1
	person_event SPRITE_POKEFAN_M, 25, 14, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgeCityNPC2, -1
	person_event SPRITE_SCHOOLBOY, 18, 23, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, SpurgeCityNPC3, -1
	person_event SPRITE_SAILOR, 14, 8, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, SpurgeCityNPC4, -1
	person_event SPRITE_BEAUTY, 7, 12, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 3, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SpurgeCityNPC5, -1
	person_event SPRITE_PSYCHIC, 13, 28, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SpurgeCitySwiftTMPerson, -1
