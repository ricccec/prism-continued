SaffronMagnetTrain_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SaffronMagnetTrainEmployee:
	farjump MagnetTrainScript

SaffronMagnetTrainNPC1:
	ctxt "Un giro in treno è"
	line "già di suo un bel"
	para "modo per"
	line "rilassarsi."
	done

SaffronMagnetTrainNPC2:
	ctxt "<``>Ci stiamo"
	line "arrivando<''>?"

	para "Che vorrebbe"
	line "dire?"

	para "Sono io che ci"
	line "sto andando."

	para "Loro è meglio che"
	line "ci siano già!"

	para "Non voglio finire"
	line "fuori dai binari"
	para "perché loro non"
	line "sono ancora là!"
	done

SaffronMagnetTrain_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $11, $8, 6, SAFFRON_CITY
	warp_def $11, $9, 7, SAFFRON_CITY

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 3
	person_event SPRITE_OFFICER, 9, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SaffronMagnetTrainEmployee, -1
	person_event SPRITE_ROCKER, 14, 11, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, SaffronMagnetTrainNPC1, -1
	person_event SPRITE_POKEFAN_F, 10,  5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXTFP, 0, SaffronMagnetTrainNPC2, -1
