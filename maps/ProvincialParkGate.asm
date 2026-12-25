ProvincialParkGate_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

ProvincialParkGateAttendant:
	faceplayer
	opentext
	writetext .introduction_text
.show_options
	getweekday
	iffalse .weekend
	if_equal 6, .weekend
	menuanonjumptable .regular_menu_header
	dw .cancelled
	dw .enter
	dw .instructions
	dw .cancelled

.weekend
	menuanonjumptable .weekend_menu_header
	dw .cancelled
	dw .enter
	dw .weekend_special
	dw .instructions
	dw .cancelled

.enter
	writetext .which_mode_text
	special PlaceMoneyTopRight
	loadmenudata .game_menu_header
	verticalmenu
	closewindow
	iffalse .cancelled
	addvar -1
	jump .joined

.weekend_special
	writetext .weekend_special_text
	special PlaceMoneyTopRight
	yesorno
	sif false
.cancelled
		jumptext .denied_text
	writebyte 3

.joined
	farscall StartParkMinigameScript
	sif true
		end
	jumptext .no_money_text

.instructions
	writetext .instructions_text
	jump .show_options

.regular_menu_header
	db $40 ;flags
	db 4, 1 ;start coordinates; initial y = final y - (2 * items + 1), initial x = final x - (longest item + 3)
	db 11, 19 ;end coordinates, next to the dialogue corner
	dw .regular_menu_options
	db 1 ;default option
.regular_menu_options
	db $80 ;print the text one tile to the right of the border
	db 3 ;option count
	db "Partecipa@"
	db "Istruzioni@"
	db "No, grazie@"

.weekend_menu_header
	db $40 ;flags
	db 2, 1 ;start coordinates; initial y = final y - (2 * items + 1), initial x = final x - (longest item + 3)
	db 11, 19 ;end coordinates, next to the dialogue corner
	dw .weekend_menu_options
	db 1 ;default option
.weekend_menu_options
	db $80 ;print the text one tile to the right of the border
	db 4 ;option count
	db "Partecipa@"
	db "Offerta weekend@"
	db "Istruzioni@"
	db "No, grazie@"

.game_menu_header
	db $40 ;flags
	db 4, 0 ;start coordinates; initial y = final y - (2 * items + 1), initial x = final x - (longest item + 3)
	db 11, 19 ;end coordinates, next to the dialogue corner
	dw .game_menu_options
	db 1 ;default option
.game_menu_options
	db $80 ;print the text one tile to the right of the border
	db 3 ;option count
	db "10 minuti ¥2000@"
	db "20 minuti ¥3500@"
	db "30 minuti ¥5000@"

.introduction_text
	ctxt "C'è una sfida in"
	line "corso qui al"
	cont "parco."

	para "Ti interessa?"
	done

.denied_text
	ctxt "E va bene, goditi"
	line "il parco."

	para "<...>"

	para "In che senso"
	line "dovrei sembrare"
	para "più interessato"
	line "al mio lavoro?"

	para "Senti, mi dicono"
	line "cosa dire, non"
	cont "come dirlo."

	para "Se ti crea"
	line "problemi, parlane"
	para "con i piani"
	line "alti."
	done

.which_mode_text
	ctxt "Per quanto tempo"
	line "vuoi giocare?"
	done

.weekend_special_text
	ctxt "L'offerta del"
	line "weekend è di 15"
	para "minuti a ¥2500."
	line "Ti interessa?"
	done

.no_money_text
	ctxt "E dai, mica è"
	line "beneficenza."

	para "Se non hai i"
	line "#dollari,"
	para "non c'è motivo di"
	line "continuare a"
	cont "scocciarmi."
	done

.instructions_text
	ctxt "-sospira-"

	para "Va bene<...> ecco"
	line "le istruzioni."

	para "Ogni punto può"
	line "contenere Ball,"
	para "un #mon o"
	line "niente del tutto."

	para "Se lotti col"
	line "#mon o prendi"
	para "gli strumenti, il"
	line "punto resterà"
	cont "vuoto per un po'."

	para "I punti vuoti si"
	line "rigenerano dopo"
	cont "circa un minuto."

	para "I #mon che"
	line "trovi qui sono più"
	para "forti di quelli"
	line "selvatici altrove,"
	para "e più spesso"
	line "cromatici."

	para "Qui non puoi"
	line "usare le tue"
	cont "# Ball."
	para "Ti verrà data una"
	line "scorta di Park"
	para "Ball, e puoi usare"
	line "anche le Ball che"
	cont "trovi nel parco."

	para "Le Park Ball non"
	line "usate vanno"
	para "restituite. Non"
	line "puoi nemmeno"
	para "portare via le"
	line "Ball trovate, ma"
	para "le terremo per le"
	line "prossime visite."

	para "Avrai anche un"
	line "limite di tempo."
	para "Allo scadere,"
	line "l'altoparlante ti"
	para "avviserà e ti"
	line "riporteremo"
	cont "all'ingresso."

	para "Allora, ti"
	line "interessa o no?"
	done

ProvincialParkGate_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 4
	warp_def $4, $0, 1, PROVINCIAL_PARK
	warp_def $5, $0, 2, PROVINCIAL_PARK
	warp_def $4, $d, 2, ROUTE_81
	warp_def $5, $d, 4, ROUTE_81

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 1
	person_event SPRITE_OFFICER, 2, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, ProvincialParkGateAttendant, -1
