RijonLeagueMura_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RijonLeagueMuraStatue:
	jumptext .text

.text
	ctxt "È una statua del"
	line "Tyranitar di Mura!"
	done

RijonLeagueMura_Mura:
	faceplayer
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	checkcode VAR_BADGES
	sif >, 19, then
		loadtrainer MURA, 2
	selse
		loadtrainer MURA, 1
	sendif
	startbattle
	reloadmapafterbattle
	playmapmusic
	showtext .after_battle_text
	playsound SFX_JUMP_KICK
	applymovement 2, .vanish
	disappear 2
	end

.vanish
	teleport_from
	remove_person
	step_end

.before_battle_text
	ctxt "Ehi ehi, uno"
	line "sfidante?"

	para "Questa non me"
	line "l'aspettavo."

	para "Di solito la gente"
	line "o viene battuta da"
	para "Sora o si"
	line "addormenta alla"
	para "lezione di"
	line "meditazione di"
	cont "Daichi."

	para "Ma essere"
	line "Allenatori è"
	cont "proprio questo!"

	para "Aspettarsi"
	line "l'imprevisto e"
	para "adattarsi a ogni"
	line "situazione."

	para "Un Allenatore deve"
	line "saper capire"
	para "quando puntare"
	line "alla vittoria o"
	para "ritirarsi per"
	line "risparmiare danni"
	cont "ai suoi #mon."

	para "Quando sfidavo io"
	line "il Campione di"
	para "Rijon, non sapevo"
	line "adattarmi ai"
	para "#mon vari e"
	line "unici dei miei"
	cont "avversari."

	para "L'incapacità di"
	line "cambiare strategia"
	para "alla fine mi è"
	line "costata il titolo."

	para "Vediamo se hai la"
	line "stoffa!"

	para "Non ti renderò le"
	line "cose facili!"
	sdone

.battle_won_text
	ctxt "Sono sbalordito."

	para "Lotti proprio come"
	line "quell'Allenatore!"

	para "Beh, direi che hai"
	line "la stoffa per"
	para "essere il Campione"
	line "di Rijon."
	done

.after_battle_text
	ctxt "Prima di entrare,"
	line "fermati a"
	para "riflettere sul tuo"
	line "viaggio e sulla"
	cont "tua crescita."

	para "Non sei più la"
	line "persona che eri"
	para "all'inizio"
	line "dell'avventura."

	para "Le prove dei"
	line "Superquattro"
	para "dimostrano che hai"
	line "tutte le qualità"
	cont "di un Campione."

	para "Hai disciplina,"
	line "potenza ed"
	para "equilibrio, e"
	line "sai adattarti a"
	cont "ogni situazione."
	sdone

RijonLeagueMura_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $3, $a, 1, RIJON_LEAGUE_LANCE
	warp_def $3, $b, 1, RIJON_LEAGUE_LANCE
	dummy_warp $9, $5

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 5, 7, SIGNPOST_READ, RijonLeagueMuraStatue

	;people-events
	db 1
	person_event SPRITE_MURA, 5, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, RijonLeagueMura_Mura, -1
