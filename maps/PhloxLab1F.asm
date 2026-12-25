PhloxLab1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw MAPCALLBACK_TILES, PhloxLabF1Tiles

PhloxLabF1RefreshMap:
	changemap PhloxLab1F_BlockData

; fallthrough
PhloxLabF1Tiles:
	checkevent EVENT_PHLOX_LAB_RED_ON
	sif false, then
		changeblock 12, 18, $3a
		changeblock 2, 2, $3a
		changeblock 8, 16, $57
		changeblock 8, 18, $3b
	sendif

	checkevent EVENT_PHLOX_LAB_BLUE_ON
	sif false, then
		changeblock 20, 18, $3a
		changeblock 20, 2, $3a
		changeblock 20, 4, $3f
		changeblock 22, 4, $41
	sendif

	checkevent EVENT_PHLOX_LAB_GREEN_ON
	sif false, then
		changeblock 6, 18, $3a
		changeblock 4, 22, $3a
		changeblock 8, 4, $3b
		changeblock 6, 4, $3f
	sendif

	checkevent EVENT_PHLOX_LAB_YELLOW_ON
	sif false, then
		changeblock 16, 2, $3a
		changeblock 8, 6, $3a
	sendif

	checkevent EVENT_PHLOX_LAB_BROWN_ON
	sif true
		return
	changeblock 16, 22, $3a
	changeblock 12, 2, $3a
	return

PhloxLab1FRedWarp1:
	switch 0

PhloxLab1FRedWarp2:
	switch 1

PhloxLab1FBlueWarp1:
	switch 2

PhloxLab1FBlueWarp2:
	switch 3

PhloxLab1FGreenWarp1:
	switch 4

PhloxLab1FGreenWarp2:
	switch 5

PhloxLab1FYellowWarp1:
	switch 6

PhloxLab1FYellowWarp2:
	switch 7

PhloxLab1FBrownWarp1:
	switch 8

PhloxLab1FBrownWarp2:
	writebyte 9

	sendif
	playsound SFX_WARP_TO
	applymovement PLAYER, .warp_from
	special FadeOutPalettes
	loadarray PhloxLabWarpCoordsArray
	cmdwitharrayargs
	db warp_command, %110
	map PHLOX_LAB_1F
	db 0, 1
	endcmdwitharrayargs
	playsound SFX_WARP_FROM
	applymovement PLAYER, .warp_to
	end

.warp_from
	teleport_from
	step_end

.warp_to
	teleport_to
	step_end

PhloxLabWarpCoordsArray:
	db 03, 02
PhloxLabWarpCoordsArrayEntrySizeEnd:
	db 13, 18
	db 21, 02
	db 21, 18
	db 05, 22
	db 07, 18
	db 17, 02
	db 09, 06
	db 17, 22
	db 13, 02

PhloxLabRedSwitch:
	switch 0

PhloxLabBlueSwitch:
	switch 1

PhloxLabGreenSwitch:
	switch 2

PhloxLabYellowSwitch:
	switch 3

PhloxLabBrownSwitch:
	writebyte 4

; toggle switch
	sendif
	pushvar
	loadarray PhloxLabSwitchArray
	readarrayhalfword 0
	checkevent -1
	sif false, then
		setevent -1
	selse
		clearevent -1
	sendif
	scall PhloxLabF1RefreshMap
	waitsfx
	playwaitsfx SFX_TWO_PC_BEEPS
	popvar
	jumptext PhloxLabSwitchText

PhloxLabSwitchArray:
	dw EVENT_PHLOX_LAB_RED_ON
PhloxLabSwitchArrayEntrySizeEnd:
	dw EVENT_PHLOX_LAB_BLUE_ON
	dw EVENT_PHLOX_LAB_GREEN_ON
	dw EVENT_PHLOX_LAB_YELLOW_ON
	dw EVENT_PHLOX_LAB_BROWN_ON

PhloxLabF1_YellowPalette:
	trainer EVENT_PHLOX_LAB_F1_YELLOW_PALETTE, PATROLLER, 17, .before_battle_text, .battle_won_text

	ctxt "Al diavolo questo"
	line "posto!"

	para "Magari me ne vado"
	line "a Kalos."

	para "Di sicuro qualcuno"
	line "là apprezzerà il"
	para "mio stile e il mio"
	line "FLARE!"
	done

.before_battle_text
	ctxt "Palette Red era un"
	line "pessimo capo che"
	para "non ha mai capito"
	line "il mio stile."

	para "Per questo perfino"
	line "tu l'hai battuto"
	cont "con facilità."
	done

.battle_won_text
	ctxt "No! Questa luce"
	line "terribile mi ha"
	cont "rovinato tutto!"
	done

PhloxLabF1_Trainer_1:
	trainer EVENT_PHLOX_LAB_F1_TRAINER_1, SCIENTIST, 4, .before_battle_text, .battle_won_text

	ctxt "A giudicare da"
	line "come lotti, devi"
	para "essere un vero"
	line "prodigio #mon."
	done

.before_battle_text
	ctxt "6 anni di studi di"
	line "medicina e"
	para "anatomia #mon:"
	line "avrò io la meglio"
	cont "in questa lotta!"
	done

.battle_won_text
	ctxt "<...>6 anni sprecati<...>"
	done

PhloxLabF1_Trainer_2:
	trainer EVENT_PHLOX_LAB_F1_TRAINER_2, SCIENTIST, 5, .before_battle_text, .battle_won_text

	ctxt "Dovrei pensare a"
	line "cambiare lavoro."
	done

.before_battle_text
	text "<...>Sì?"
	done

.battle_won_text
	ctxt "Non mi pagano"
	line "abbastanza per"
	cont "prendermela."
	done

PhloxLabF1_Trainer_3:
	trainer EVENT_PHLOX_LAB_F1_TRAINER_3, SCIENTIST, 6, .before_battle_text, .battle_won_text

	ctxt "Con un po' più di"
	line "riguardo, non"
	para "rischieresti di"
	line "farci licenziare."
	done

.before_battle_text
	ctxt "Ancora tu! Mi sono"
	line "appena iscritto"
	para "all'assicurazione"
	line "sanitaria interna."

	para "Non ti lascerò"
	line "far crollare"
	cont "questa azienda."
	done

.battle_won_text
	ctxt "Vabbè, mi tocca"
	line "fare domanda di"
	cont "disoccupazione."
	done

PhloxLabF1_Trainer_4:
	trainer EVENT_PHLOX_LAB_F1_TRAINER_4, SCIENTIST, 7, .before_battle_text, .battle_won_text

	ctxt "Un giorno farò"
	line "guadagnare milioni"
	cont "a questa azienda."

	para "Allora dovranno"
	line "aumentarmi questo"
	cont "misero stipendio."
	done

.before_battle_text
	ctxt "C'è ancora tanta"
	line "ricerca da"
	cont "portare avanti!"

	para "Ti fermerò!"
	done

.battle_won_text
	ctxt "Devo salvare i"
	line "miei risultati per"
	cont "pubblicarli poi."
	done

PhloxLabSwitchText:
	start_asm
	ldh a, [hScriptVar]
	ld hl, .colors
	call GetNthString
	ld d, h
	ld e, l
	call CopyName1
	ld hl, .text
	ret

.text
	ctxt "Interruttore"
	line "<STRBF2> premuto!"
	done

.colors
	db "Rosso@"
	db "Blu@"
	db "Verde@"
	db "Giallo@"
	db "Marrone@"

PhloxLabJournal_1:
	jumptext .text

.text
	ctxt "Sembra la pagina"
	line "di un diario."

	para "<...>"

	para "6 feb 1986"
	line "Cremisopoli:"
	para "i potenziamenti"
	line "sul neonato"
	cont "iniziano subito."

	para "In attesa di dati."
	done

PhloxLabJournal_2:
	jumptext .text

.text
	ctxt "2 set 1986"
	line "Nessuna notizia"
	para "dal laboratorio di"
	line "Cremisopoli da"
	cont "oltre 24 ore."

	para "Temo sia successo"
	line "qualcosa di"
	cont "terribile."
	done

PhloxLabJournal_3:
	jumptext .text

.text
	ctxt "15 set 1986"
	line "Rapporto del n. 03"
	cont "da Cremisopoli."

	para "Lab distrutto,"
	line "causa ignota."

	para "Le autorità"
	line "indagano."

	para "Fuji è sparito col"
	line "soggetto primario:"
	para "probabile"
	line "tradimento."

	para "Ordinato al n. 03"
	line "di recuperare più"
	para "attrezzature"
	line "possibile e di non"
	cont "farsi scoprire."
	done


PhloxLab1F_MapEventHeader:: db 0, 0

.Warps: db 3
	warp_def 23, 14, 3, PHLOX_TOWN
	warp_def 23, 15, 3, PHLOX_TOWN
	warp_def 7, 18, 1, PHLOX_LAB_2F

.CoordEvents: db 10
	xy_trigger 0, 18, 13, PhloxLab1FRedWarp1, EVENT_PHLOX_LAB_RED_ON
	xy_trigger 0, 02, 03, PhloxLab1FRedWarp2, EVENT_PHLOX_LAB_RED_ON
	xy_trigger 0, 18, 21, PhloxLab1FBlueWarp1, EVENT_PHLOX_LAB_BLUE_ON
	xy_trigger 0, 02, 21, PhloxLab1FBlueWarp2, EVENT_PHLOX_LAB_BLUE_ON
	xy_trigger 0, 18, 07, PhloxLab1FGreenWarp1, EVENT_PHLOX_LAB_GREEN_ON
	xy_trigger 0, 22, 05, PhloxLab1FGreenWarp2, EVENT_PHLOX_LAB_GREEN_ON
	xy_trigger 0, 06, 09, PhloxLab1FYellowWarp1, EVENT_PHLOX_LAB_YELLOW_ON
	xy_trigger 0, 02, 17, PhloxLab1FYellowWarp2, EVENT_PHLOX_LAB_YELLOW_ON
	xy_trigger 0, 02, 13, PhloxLab1FBrownWarp1, EVENT_PHLOX_LAB_BROWN_ON
	xy_trigger 0, 22, 17, PhloxLab1FBrownWarp2, EVENT_PHLOX_LAB_BROWN_ON

.BGEvents: db 8
	signpost 16, 16, SIGNPOST_UP, PhloxLabRedSwitch
	signpost  0,  4, SIGNPOST_UP, PhloxLabBlueSwitch
	signpost 0, 16, SIGNPOST_UP, PhloxLabGreenSwitch
	signpost 16, 2, SIGNPOST_UP, PhloxLabYellowSwitch
	signpost 0, 12, SIGNPOST_UP, PhloxLabBrownSwitch
	signpost 18, 19, SIGNPOST_UP, PhloxLabJournal_1
	signpost 22,  3, SIGNPOST_UP, PhloxLabJournal_2
	signpost 12, 21, SIGNPOST_UP, PhloxLabJournal_3

.ObjectEvents: db 6 ; FIXME
	person_event SPRITE_SCIENTIST, 20, 3, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, PhloxLabF1_Trainer_1, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 3, 4, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, PhloxLabF1_Trainer_2, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 11, 19, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, PhloxLabF1_Trainer_3, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 9, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, PhloxLabF1_Trainer_4, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_PALETTE_PATROLLER, 9, 10, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_GENERICTRAINER, 3, PhloxLabF1_YellowPalette, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_POKE_BALL, 7, 14, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_METRONOME, 0, EVENT_PHLOX_F1_TM51
	person_event SPRITE_POKE_BALL, 8, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, MAX_REVIVE, EVENT_PHLOX_ITEM_MAX_REVIVE
