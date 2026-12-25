HeathVillage_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_HEATH_VILLAGE
	return

HeathVillageForestSign:
	ctxt "Bosco di Rinji"
	done

HeathVillageRestHouseSign:
	ctxt "Punto di ristoro"
	done

HeathVillageVillageSign:
	ctxt "Custode di ricche"
	next "tradizioni"
	done

HeathVillageNPC1:
	ctxt "So scalare ogni"
	line "monte di Naljo!"

	para "Forse un giorno"
	line "scalerò altre"
	para "montagne"
	line "famose."
	done

HeathVillageNPC2:
	ctxt "Qui dentro c'è un"
	line "piccolo santuario"
	para "dedicato ai"
	line "Guardiani di"
	cont "Naljo."

	para "Gli abitanti lo"
	line "visitano ogni"
	para "giorno sperando"
	line "che si risveglino"
	para "e veglino di"
	line "nuovo su di noi."
	done

HeathVillageNPC3:
	ctxt "Userò i #mon di"
	line "tipo Erba, come"
	cont "Rinji."

	para "Rinji ama tutto"
	line "della natura, ed"
	para "è furioso per i"
	line "cambiamenti che"
	para "subisce la nostra"
	line "cara regione."
	done

HeathVillageNPC4:
	ctxt "Adoro le"
	line "tradizioni del"
	cont "villaggio."

	para "Sono un bel"
	line "diversivo dalla"
	para "modernità che"
	line "affligge la"
	cont "società."
	done

HeathVillageBicycleNPC:
	faceplayer
	checkevent EVENT_GOT_BICYCLE
	sif true
		jumptext .already_gave_bicycle_text
	opentext
	writetext .introduction_text
	callasm .CheckStepCounter
	sif false
		jumptext .not_enough_steps_text
	writetext .give_bicycle_text
	verbosegiveitem BICYCLE, 1
	setevent EVENT_GOT_BICYCLE
	endtext

.CheckStepCounter
	xor a
	ldh [hScriptVar], a
	ld hl, wGlobalStepCounter + 3
	ld a, [hld]
	or [hl]
	jr nz, .enoughSteps
	dec hl
	ld a, [hld]
	cp HIGH(10000)
	ret c
	jr nz, .enoughSteps
.checkLower
	ld a, [hl]
	cp LOW(10000)
	ret c
.enoughSteps
	ld a, $1
	ldh [hScriptVar], a
	ret

.introduction_text
	ctxt "Oggi la gente non"
	line "apprezza"
	cont "abbastanza le"
	cont "proprie gambe."
	prompt

.not_enough_steps_text
	ctxt "Hmm<...> le tue"
	line "scarpe non sono"
	cont "abbastanza"
	cont "consumate."

	para "Torna quando"
	line "avrai mostrato di"

	para "apprezzare il"
	line "potere del"
	cont "camminare."
	done

.give_bicycle_text
	ctxt "Dalle tue scarpe"
	line "vedo che hai"
	para "fatto molti"
	line "passi."

	para "È bello conoscere"
	line "gente che usa"
	para "ancora i propri"
	line "piedi."

	para "In segno di"
	line "gratitudine,"
	para "prendi questa"
	line "Bicicletta!"
	sdone

.already_gave_bicycle_text
	ctxt "Ti diverti con la"
	line "tua Bicicletta?"

	para "È incredibile"
	line "quante cose sanno"
	para "fare le tue"
	line "gambe!"
	done

HeathVillage_MapEventHeader:: db 0, 0

.Warps
	db 8
	warp_def 19, 32, 4, HEATH_GYM_GATE
	warp_def 18, 32, 3, HEATH_GYM_GATE
	warp_def 1, 3, 1, HEATH_HOUSE_TM30
	warp_def 21, 11, 1, HEATH_HOUSE_TM35
	warp_def 9, 17, 1, HEATH_INN
	warp_def 25, 19, 1, HEATH_HOUSE_WEAVER
	warp_def 10, 33, 1, HEATH_GATE
	warp_def 11, 33, 2, HEATH_GATE

.CoordEvents
	db 0

.BGEvents
	db 3
	signpost 16, 32, SIGNPOST_LOAD, HeathVillageForestSign
	signpost 11, 15, SIGNPOST_LOAD, HeathVillageRestHouseSign
	signpost 23, 13, SIGNPOST_LOAD, HeathVillageVillageSign

.ObjectEvents
	db 5
	person_event SPRITE_BLACK_BELT, 12, 13, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 8, PERSONTYPE_TEXTFP, 0, HeathVillageNPC1, -1
	person_event SPRITE_COOLTRAINER_F, 26, 21, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, HeathVillageNPC2, -1
	person_event SPRITE_YOUNGSTER, 14, 9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HeathVillageNPC3, -1
	person_event SPRITE_COOLTRAINER_F, 31, 6, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 8, PERSONTYPE_TEXTFP, 0, HeathVillageNPC4, -1
	person_event SPRITE_BLACK_BELT, 24, 9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, HeathVillageBicycleNPC, -1
