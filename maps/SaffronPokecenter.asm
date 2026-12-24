SaffronPokecenter_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaffronPokecenterNPC1:
	ctxt "L'amministratore"
	line "della Silph SpA"
	para "è stato Campione"
	line "di Kanto."

	para "Mica male come"
	line "curriculum!"
	done

SaffronPokecenterNPC2:
	ctxt "Il Magnetotreno si"
	line "è ampliato negli"
	cont "ultimi anni."

	para "Ora arriva in"
	line "quattro regioni!"
	done

SaffronPokecenterNPC3:
	ctxt "Ho sentito che"
	line "degli Allenatori"
	para "leggendari vivono"
	line "su un'isola"
	cont "segreta."

	para "È solo una voce:"
	line "nessuno sa dove"
	para "siano, di questi"
	line "tempi."
	done

SaffronPokecenter_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $7, $4, 9, SAFFRON_CITY
	warp_def $7, $5, 9, SAFFRON_CITY
	warp_def $0, $7, 1, POKECENTER_BACKROOM

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_NURSE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_JUMPSTD, 0, pokecenternurse, -1
	person_event SPRITE_GENTLEMAN, 4, 8, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SaffronPokecenterNPC1, -1
	person_event SPRITE_FISHING_GURU, 5, 3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SaffronPokecenterNPC2, -1
	person_event SPRITE_POKEFAN_F, 3, 0, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SaffronPokecenterNPC3, -1
