HeathHouseWeaver_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HeathShrineNPC:
	checkflag EVENT_VARANEOUS_REVIVED
	sif false
		jumptextfaceplayer .not_awakened_text
	jumptextfaceplayer .awakened_text

.not_awakened_text
	ctxt "Sarebbe"
	line "emozionante se i"
	para "leggendari si"
	line "risvegliassero."

	para "Da bambino, mio"
	line "nonno mi"
	para "raccontava la"
	line "vita di quando"
	para "loro c'erano"
	line "ancora."

	para "La vita era più"
	line "semplice, ma più"
	cont "felice."
	done

.awakened_text
	ctxt "I leggendari si"
	line "sono risvegliati!"

	para "Sono felice di"
	line "poter vedere coi"
	para "miei occhi i"
	line "nostri Guardiani!"
	done

HeathShrinePodium:
	ctxt "Secoli fa, Naljo"
	line "era solo oceano."

	para "Durante le grandi"
	line "guerre, i"
	para "leggendari"
	line "crearono nuove"
	para "isole remote,"
	line "senza guerre,"
	para "dove tutti"
	line "potessero vivere"
	cont "in pace."

	para "Varaneous e gli"
	line "altri vennero da"
	para "tutto il mondo"
	line "per costruire la"
	para "nostra casa e"
	line "proteggerci dagli"
	cont "stranieri."

	para "#mon e persone"
	line "vissero in pace"
	para "e armonia per"
	line "secoli, finché un"
	para "folle non rubò le"
	line "loro sfere."

	para "Le sfere erano la"
	line "fonte dei loro"
	cont "poteri."

	para "Senza le sfere, i"
	line "Guardiani caddero"
	para "in un sonno"
	line "profondo."

	para "Dormono ancora"
	line "oggi."

	para "Con la regione"
	line "indifesa, gente"
	para "da tutto il mondo"
	line "si trasferì qui"
	para "e iniziò ad"
	line "abbattere la"
	para "natura creata dai"
	line "Guardiani per"
	para "costruire città e"
	line "paesi."

	para "Portarono con sé"
	line "gli stress e le"
	para "complicazioni del"
	line "mondo moderno."

	para "Molti nativi di"
	line "Naljo accolgono"
	para "gli stranieri a"
	line "braccia aperte,"
	para "ma alcuni vivono"
	line "per cercare le"
	cont "sfere perdute."

	para "Se una sfera"
	line "torna al suo"
	para "Guardiano, lui si"
	line "risveglierà!"

	para "Il nostro"
	line "Guardiano potrà"
	para "preservare la"
	line "nostra cultura e"
	para "proteggerci di"
	line "nuovo dagli"
	cont "stranieri."
	done

HeathHouseWeaver_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $9, $5, 6, HEATH_VILLAGE
	warp_def $9, $6, 6, HEATH_VILLAGE

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 4, 7, SIGNPOST_TEXT, HeathShrinePodium
	signpost 4, 8, SIGNPOST_TEXT, HeathShrinePodium

.ObjectEvents
	db 1
	person_event SPRITE_GRAMPS, 3, 2, SPRITEMOVEDATA_WANDER, 3, 3, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, HeathShrineNPC, -1
