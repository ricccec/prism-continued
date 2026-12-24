RijonLeagueSora_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RijonLeagueSora_Sora:
	faceplayer
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	checkcode VAR_BADGES
	sif >, 19, then
		loadtrainer SORA, 2
	selse
		loadtrainer SORA, 1
	sendif
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	playsound SFX_WHIRLWIND
	applymovement 2, .vanish
	disappear 2
	end

.vanish
	teleport_from
	remove_person
	step_end

.before_battle_text
	ctxt "Come va,"
	line "Allenatore?"

	para "O dovrei dire<...>"
	line "SFIDANTE!"

	para "Ecco, suona già"
	line "molto meglio."

	para "Sono Sora: alleno"
	line "i #mon volanti"
	para "per la Lega di"
	line "Rijon!"

	para "Hai superato il"
	line "primo cancello,"
	para "ma da qui in poi"
	line "si fa sempre più"
	cont "dura, chiaro?"

	para "Cerca di non farti"
	line "spazzare via dalla"
	cont "mia potenza!"
	sdone

.battle_won_text
	ctxt "Sono senza fiato!"
	done

.after_battle_text
	ctxt "Sul serio, pochi"
	line "Allenatori sanno"
	para "sopraffarmi, ma mi"
	line "fa piacere: dai"
	cont "buone vibrazioni."

	para "Se mi hai battuto,"
	line "tu e i tuoi"
	para "#mon avete la"
	line "forza interiore"
	para "per superare le"
	line "sfide della Lega."

	para "Congratulazioni,"
	line "sfidante!"

	para "Avanti, al"
	line "prossimo"
	cont "avversario."
	sdone

RijonLeagueSora_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	dummy_warp $10, $3
	warp_def $5, $10, 1, RIJON_LEAGUE_DAICHI
	warp_def $5, $11, 1, RIJON_LEAGUE_DAICHI

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 1
	person_event SPRITE_SORA, 5, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, RijonLeagueSora_Sora, -1
