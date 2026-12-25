OxalisSalon_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

OxalisSalonStylistScript:
	opentext
	special PlaceMoneyTopRight
	writetext .introduction_text
	yesorno
	iffalse .no
	checkmoney 0, 1000
	sif =, 2
		jumptext .no_money_text
	waitsfx
	playsound SFX_TRANSACTION
	takemoney 0, 1000
	special PlaceMoneyTopRight
	writetext .said_yes_text
	closetext
	refreshscreen
	callasm OxalisSalonCustomization
	anonjumptable
	dw .giveBackMoney
	dw .done
	dw .didNotChange

.giveBackMoney
	givemoney 0, 1000
.no
	jumptext .said_no_text

.done
	jumptext .done_text

.didNotChange
	givemoney 0, 1000
	jumptext .no_change_text

.introduction_text
	ctxt "Ciao, tesoro!"

	para "Non ti piace il"
	line "tuo aspetto?"

	para "Niente paura: ci"
	line "penso io con un"
	para "restyling alla"
	line "moda!"

	para "Solo ¥1000!"
	done

.said_yes_text
	ctxt "Magnifico!"

	para "Cominciamo!"
	sdone

.said_no_text
	ctxt "Che grande"
	line "delusione."

	para "Ripensaci, in"
	line "futuro."
	done

.no_money_text
	ctxt "Non si paga con"
	line "gli spiccioli del"
	cont "salvadanaio."

	para "Torna quando ne"
	line "avrai abbastanza."
	done

.done_text
	ctxt "Ecco fatto!"

	para "Adesso sì che hai"
	line "un bell'aspetto!"

	para "Torna presto!"
	done

.no_change_text
	ctxt "Come? Non hai"
	line "cambiato look per"
	cont "niente!"

	para "In tal caso ti"
	line "rimborso."

	para "Torna quando"
	line "vorrai un look"
	cont "diverso."
	done

OxalisSalonNPC1:
	ctxt "Quella signora è"
	line "un vero genio!"

	para "Dovresti vedere"
	line "com'ero prima!"
	done

OxalisSalonNPC2:
	ctxt "Non stravolgerti"
	line "troppo!"

	para "Una volta, dopo"
	line "un restyling, i"
	para "miei #mon non"
	line "mi riconoscevano!"
	done

OxalisSalonNPC3:
	ctxt "Capelli così"
	line "richiedono tempo"
	cont "e cura."

	para "Perciò vengo qui"
	line "in continuazione!"
	done

OxalisSalon_MapEventHeader: ;filler
	db 0, 0

;warps
	db 2
	warp_def $9, $6, 1, OXALIS_CITY
	warp_def $9, $7, 1, OXALIS_CITY

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 4
	person_event SPRITE_TEACHER, 1, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, OxalisSalonStylistScript, -1
	person_event SPRITE_BUENA, 5, 3, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_TEXTFP, 0, OxalisSalonNPC1, -1
	person_event SPRITE_POKEFAN_F, 7, 9, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, OxalisSalonNPC2, -1
	person_event SPRITE_ROCKER, 6, 5, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TEXTFP, 0, OxalisSalonNPC3, -1
