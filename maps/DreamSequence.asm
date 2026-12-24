DreamSequence_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_OBJECTS, .FixSelfImageSprite

.FixSelfImageSprite
	scriptstartasm
	ld a, [wPlayerCharacteristics]
	and $f
	add LOW(PlayerSprites)
	ld l, a
	adc HIGH(PlayerSprites)
	sub l
	ld h, a
	ld a, [hl]
	ld [wMap3ObjectSprite], a
	scriptstopasm
	return

DreamSequenceNPC1:
	ctxt "Sono la mamma!"

	para "Dove sei?"

	para "Mi manchi, torna"
	line "a casa ti prego!"

	para "Ho solo te!"
	done

DreamSequenceNPC2:
	ctxt "Abbandono e"
	line "tradimento."

	para "La tua famiglia è"
	line "nota solo per"
	cont "questo<...>"
	done

DreamSequenceNPC3:
	faceplayer
	showtext .text
	warp DREAM_NEW_BARK, 23, 5
	jumptext .after_warp_text

.after_warp_text
	ctxt "Realtà o"
	line "finzione?"
	done

.text
	ctxt "Ora ti trovi in"
	line "demenza."

	para "Ossia, la"
	line "dimensione dei"
	cont "sogni."

	para "Vuoi svegliarti"
	line "dal tuo sonno?"

	para "Per farlo devi"
	line "avere una forte"
	cont "epifania."

	para "Io so dove puoi"
	line "trovarla."

	para "Rilassati e va'"
	line "dove ti porta la"
	cont "mente<...>"
	sdone

DreamSequence_MapEventHeader:: db 0, 0

.Warps
	db 0

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 3
	person_event SPRITE_BIRD, 19, 22, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, DreamSequenceNPC1, -1
	person_event SPRITE_NURSE, 16, 10, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, DreamSequenceNPC2, -1
	person_event SPRITE_P0, 25, 25, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_PLAYER, PERSONTYPE_SCRIPT, 0, DreamSequenceNPC3, -1
