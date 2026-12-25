MoundB3F_MapScriptHeader:
MoundB3FDark_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_NEWMAP, MoundCave_ResetFlash

MoundMinecart:
	farjump MinecartScript

MoundB3F_PaletteGreen:
	trainer EVENT_MOUND_B3F_PALETTE_GREEN, PATROLLER, 12, .before_battle_text, .battle_won_text

	ctxt "Senti, la dinamite"
	line "te la sei"
	para "guadagnata: va' a"
	line "prenderla e"
	cont "lasciami in pace."

	para "Ci rincontreremo,"
	line "quando sarà il"
	cont "momento giusto."
	done

.before_battle_text
	ctxt "Mi stupisce"
	line "vederti fin"
	cont "qui<...>"

	para "<...><PLAYER>!"

	para "Sì, so il tuo"
	line "nome<...> e molte"
	cont "altre cose."

	para "Non puoi"
	line "sfuggirci: ti"
	cont "troveremo!"

	para "E ora, giovane,"
	line "lottiamo!"
	done

.battle_won_text
	ctxt "Maledizione!"

	para "Avrai vinto"
	line "stavolta<...>"
	para "<...>ma non puoi fare"
	line "dei #mon il tuo"
	cont "scudo per sempre!"

	para "Dietro i tuoi"
	line "fedeli #mon c'è"
	para "solo una creatura"
	line "indifesa."

	para "Ma, come gli"
	line "umani, i #mon"
	cont "sono usa e getta."

	para "Quando sarà il"
	line "momento, il mondo"
	para "vedrà quanto siete"
	line "vulnerabili!"
	done

MoundB3F_PaletteBlue:
	trainer EVENT_MOUND_B3F_PALETTE_BLUE, PATROLLER, 9, .before_battle_text, .battle_won_text

	ctxt "Tutti devono pur"
	line "campare, e io"
	cont "campo così."

	para "Lo ammetto, non è"
	line "molto ortodosso."
	done

.before_battle_text
	ctxt "Oh, sei tu."

	para "Sei chi stiamo"
	line "cercando."

	para "Beh, è Patroller"
	line "Red a cercarti,"
	cont "in realtà<...>"

	para "Mi serviva un"
	line "impiego: ho"
	para "trovato solo"
	line "questo."

	para "Spero di cavarmela"
	line "bene."
	done

.battle_won_text
	ctxt "Non possono"
	line "incolparmi: è il"
	para "mio primo giorno,"
	line "dopotutto."
	done

MoundB3F_PalettePink:
	trainer EVENT_MOUND_B3F_PALETTE_PINK, PATROLLER, 6, .before_battle_text, .battle_won_text

	ctxt "Non vediamo"
	line "Patroller Red da"
	para "stamattina: tocca"
	line "fare la missione"
	cont "da soli."

	para "Se lo vedi, digli"
	line "che Pink esige un"
	para "discorsetto a tu"
	line "per tu con Red!"
	done

.before_battle_text
	ctxt "Ehi."

	para "Ehi!"

	para "Non ignorarmi!"
	done

.battle_won_text
	ctxt "Gah, sei proprio"
	line "come Red!"
	done

MoundB3F_MapEventHeader::
MoundB3FDark_MapEventHeader:: db 0, 0

.Warps
	db 69
	warp_def $07, $25, $06, MOUND_F1
	warp_def $11, $17, $02, MOUND_B2F
	warp_def $39, $0D, $03, MOUND_B2F
	warp_def $10, $15, $01, MOUND_B2F
	warp_def $11, $15, $01, MOUND_B2F
	warp_def $12, $16, $01, MOUND_B2F
	warp_def $12, $17, $01, MOUND_B2F
	warp_def $12, $18, $01, MOUND_B2F
	warp_def $12, $19, $01, MOUND_B2F
	warp_def $13, $19, $01, MOUND_B2F
	warp_def $13, $18, $01, MOUND_B2F
	warp_def $13, $17, $01, MOUND_B2F
	warp_def $13, $16, $01, MOUND_B2F
	warp_def $14, $15, $01, MOUND_B2F
	warp_def $15, $15, $01, MOUND_B2F
	warp_def $1C, $14, $10, MOUND_B2F
	warp_def $1C, $15, $11, MOUND_B2F
	warp_def $1C, $16, $12, MOUND_B2F
	warp_def $1C, $17, $13, MOUND_B2F
	warp_def $1C, $18, $14, MOUND_B2F
	warp_def $1C, $19, $15, MOUND_B2F
	warp_def $1D, $1B, $16, MOUND_B2F
	warp_def $1E, $1B, $17, MOUND_B2F
	warp_def $1F, $1B, $18, MOUND_B2F
	warp_def $20, $1B, $19, MOUND_B2F
	warp_def $21, $1B, $1A, MOUND_B2F
	warp_def $22, $1B, $1B, MOUND_B2F
	warp_def $23, $19, $1C, MOUND_B2F
	warp_def $23, $18, $1D, MOUND_B2F
	warp_def $23, $17, $1E, MOUND_B2F
	warp_def $23, $16, $1F, MOUND_B2F
	warp_def $23, $15, $20, MOUND_B2F
	warp_def $23, $14, $21, MOUND_B2F
	warp_def $22, $12, $22, MOUND_B2F
	warp_def $21, $12, $23, MOUND_B2F
	warp_def $20, $12, $24, MOUND_B2F
	warp_def $1F, $12, $25, MOUND_B2F
	warp_def $1E, $12, $26, MOUND_B2F
	warp_def $1D, $12, $27, MOUND_B2F
	warp_def $2A, $1A, $01, MOUND_B2F
	warp_def $2B, $1A, $01, MOUND_B2F
	warp_def $1C, $12, $01, MOUND_B2F
	warp_def $1C, $1B, $01, MOUND_B2F
	warp_def $23, $12, $01, MOUND_B2F
	warp_def $23, $1B, $01, MOUND_B2F
	warp_def $32, $0B, $01, MOUND_B2F
	warp_def $32, $0A, $01, MOUND_B2F
	warp_def $33, $0A, $01, MOUND_B2F
	warp_def $34, $0A, $01, MOUND_B2F
	warp_def $35, $0A, $01, MOUND_B2F
	warp_def $36, $0A, $01, MOUND_B2F
	warp_def $37, $0A, $01, MOUND_B2F
	warp_def $37, $0B, $01, MOUND_B2F
	warp_def $37, $0C, $01, MOUND_B2F
	warp_def $37, $0D, $01, MOUND_B2F
	warp_def $38, $0E, $01, MOUND_B2F
	warp_def $39, $0E, $01, MOUND_B2F
	warp_def $12, $15, $01, MOUND_B2F
	warp_def $13, $15, $01, MOUND_B2F
	warp_def $1C, $13, $3C, MOUND_B2F
	warp_def $1C, $1A, $3D, MOUND_B2F
	warp_def $23, $13, $3E, MOUND_B2F
	warp_def $23, $1A, $3F, MOUND_B2F
	warp_def $31, $0B, $01, MOUND_B2F
	warp_def $37, $0E, $01, MOUND_B2F
	warp_def $2D, $29, $42, MOUND_B2F
	warp_def $05, $0D, $45, MOUND_B3F
	warp_def $01, $0D, $04, SPURGE_CITY
	warp_def $07, $1F, $43, MOUND_B3F

.CoordEvents
	db 0

.BGEvents
	db 6
	signpost 15, 21, SIGNPOST_READ, MoundLightSwitch
	signpost 41, 27, SIGNPOST_READ, MoundLightSwitch
	signpost 43, 41, SIGNPOST_READ, MoundLightSwitch
	signpost 33, 23, SIGNPOST_READ, MoundLightSwitch
	signpost 53, 15, SIGNPOST_READ, MoundLightSwitch
	signpost 58, 8, SIGNPOST_READ, MoundMinecart

.ObjectEvents
	db 5
	person_event SPRITE_POKE_BALL, 15, 4, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, DYNAMITE, EVENT_MOUND_B3F_ITEM_DYNAMITE_1
	person_event SPRITE_POKE_BALL, 42, 27, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, DYNAMITE, EVENT_MOUND_B3F_ITEM_DYNAMITE_2
	person_event SPRITE_PALETTE_PATROLLER, 47, 40, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 2, MoundB3F_PaletteGreen, EVENT_MOUND_B3F_PALETTE_GREEN
	person_event SPRITE_PALETTE_PATROLLER, 44, 26, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, MoundB3F_PaletteBlue, EVENT_MOUND_B3F_PALETTE_BLUE
	person_event SPRITE_PALETTE_PATROLLER, 21, 7, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 2, MoundB3F_PalettePink, EVENT_MOUND_B3F_PALETTE_PINK
