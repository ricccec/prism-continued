AcaniaLighthouseF1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AcaniaLighthouseF1NPC:
	ctxt "La gente butta di"
	line "tutto nel fuoco"
	para "in cima a questa"
	line "torre."

	para "È vitale che la"
	line "luce resti"
	para "accesa, o le navi"
	line "faranno naufragio"
	cont "qui."

	para "Se il combustibile"
	line "scarseggia, dentro"
	cont "ci va di tutto!"

	para "Certi strambi del"
	line "governo vogliono"
	para "sostituirla con"
	line "una luce"
	cont "elettronica."

	para "Ah!"

	para "Diavolerie"
	line "tecnologiche!"
	done

AcaniaLighthouseF1_MapEventHeader:: db 0, 0

.Warps
	db 3
	warp_def $11, $8, 6, ACANIA_DOCKS
	warp_def $11, $9, 6, ACANIA_DOCKS
	warp_def $b, $9, 1, ACANIA_LIGHTHOUSE_F2

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_SAILOR, 11,  7, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, AcaniaLighthouseF1NPC, -1
