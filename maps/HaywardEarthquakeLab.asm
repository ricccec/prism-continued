HaywardEarthquakeLab_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HaywardEarthquakeLabNPC1:
	ctxt "Quando sta per"
	line "arrivare un"
	cont "terremoto,"
	para "mandiamo a tutti"
	line "un avviso, così"
	para "possono mettersi"
	line "al sicuro."

	para "Purtroppo non"
	line "li rileviamo con"
	para "lo stesso"
	line "anticipo di altri"
	cont "disastri."
	done

HaywardEarthquakeLabNPC2:
	start_asm
	ld a, [wOptions2]
	and 1 << 2
	ld de, .kilometers_text
	jr z, .selected
	ld de, .miles_text
.selected
	push bc
	call CopyName1
	pop bc
	ld hl, .text
	ret

.kilometers_text
	db "chilometri@"
.miles_text
	db "miglia@"

.text
	ctxt "Qualcuno seppellì"
	line "delle strane"
	cont "sfere in Naljo."

	para "Sottoterra, il"
	line "loro potere fluì"
	para "nelle placche per"
	line "vari <STRBF2>." ;selected unit of measurement

	para "Ma una volta"
	line "dissotterrate,"
	para "le placche"
	line "persero di colpo"
	cont "quel potere."

	para "Così le placche"
	line "si spostarono,"
	para "causando enormi"
	line "terremoti."

	para "La prima sfera fu"
	line "trovata 5 anni"
	para "fa, scatenando un"
	line "terremoto su in"
	cont "Johto."

	para "Fiordoropoli fu"
	line "distrutta, ma la"
	para "ricostruzione è"
	line "ormai quasi"
	cont "finita."
	done

HaywardEarthquakeLab_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 7, 2, 3, HAYWARD_CITY
	warp_def 7, 3, 3, HAYWARD_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_SCIENTIST, 3, 6, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HaywardEarthquakeLabNPC1, -1
	person_event SPRITE_SCIENTIST, 5, 2, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HaywardEarthquakeLabNPC2, -1
