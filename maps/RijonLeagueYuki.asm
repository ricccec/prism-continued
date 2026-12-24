RijonLeagueYuki_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RijonLeagueYuki_Yuki:
	faceplayer
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	checkcode VAR_BADGES
	sif >, 19, then
		loadtrainer YUKI, 2
	selse
		loadtrainer YUKI, 1
	sendif
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	applymovement 2, .step_away
	disappear 2
	end

.step_away
	teleport_from
	remove_person
	step_end

.before_battle_text
	ctxt "Ti do il"
	line "benvenuto,"
	cont "Allenatore!"

	para "Ciò che hai"
	line "vissuto nel tuo"
	para "viaggio è"
	line "unico."

	para "Chiunque può"
	line "vincere nelle"
	para "Palestre e"
	line "attraversare le"
	para "Caverne Seneca,"
	line "ma nessuno come"
	cont "hai fatto tu."

	para "Sei come un fiocco"
	line "di neve che"
	para "volteggia"
	line "nell'aria gelida"
	para "di montagna in un"
	line "mattino d'inverno."

	para "Sono Yuki, asso"
	line "del tipo Ghiaccio"
	para "di Naljo e la tua"
	line "prima sfida nella"
	cont "Lega di Rijon."

	para "Dai il meglio"
	line "di te!"
	sdone

.battle_won_text
	ctxt "Che modo di"
	line "rompere il"
	cont "ghiaccio!"
	done

.after_battle_text
	ctxt "Resistendo al mio"
	line "assalto glaciale,"
	para "hai dimostrato che"
	line "tu e i tuoi"
	para "#mon potete"
	line "reggere a tutto!"

	para "Vai nella prossima"
	line "sala: ti attende"
	para "la prossima"
	line "sfida."
	sdone

RijonLeagueYuki_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	dummy_warp $11, $2
	warp_def $5, $d, 1, RIJON_LEAGUE_SORA

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 1
	person_event SPRITE_YUKI, 8, 12, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, RijonLeagueYuki_Yuki, -1
