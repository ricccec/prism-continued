RijonLeagueLance_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

RijonLeagueLance_Lance:
	faceplayer
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	checkcode VAR_BADGES
	sif >, 19, then
		loadtrainer CHAMPION, 2
	selse
		loadtrainer CHAMPION, 1
	sendif
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .after_battle_text
	special FadeOutPalettes
	wait 20
	warpfacing UP, RIJON_LEAGUE_PARTY, 11, 7
	opentext
	writetext .family_gathering_text_1
	writetext .family_gathering_text_2
	writetext .family_gathering_text_3
	checkevent EVENT_RIJON_LEAGUE_WON
	sif false, then
		writetext .give_pass_text
		verbosegiveitem RIJON_PASS, 1
		setevent EVENT_RIJON_LEAGUE_WON
		waitbutton
	sendif
	showtext .family_gathering_text_end
	special FadeOutPalettes
	checkcode VAR_BADGES
	;reset un-caught legendary spawns if player has all badges
	sif =, 20, then
		writebyte EVENTMONRESPAWN_ARTICUNO
.loop
		callasm RespawnMonFromScript
		addvar 1
		if_less_than NUM_EVENTMONRESPAWNS, .loop
	sendif
	special HealParty
	wait 30
	warpfacing UP, RIJON_LEAGUE_CHAMPION_ROOM, 5, 10
	follow 2, PLAYER
	applymovement 2, .lanceWalksUp
	opentext
	writetext .hall_of_fame_text
	writebyte 2
	special HealMachineAnim
	callasm RunHallOfFameFromScript
	end

.lanceWalksUp
	step_up
	step_up
	step_up
	step_up
	step_left
	step_end

.before_battle_text
	ctxt "Tesoro mio!"

	para "Quanto mi"
	line "mancavi."

	para "Saputo del crollo"
	line "in galleria, mi"
	para "precipitai a"
	line "liberare tutti i"
	para "passaggi"
	line "sotterranei per"
	cont "cercarti."

	para "Alla fine"
	line "incontrai il Prof."
	para "Ilk, che studiava"
	line "le strane attività"
	para "sismiche proprio"
	line "in quelle grotte!"

	para "Mi descrisse un"
	line "giovane Allenatore"
	para "rimasto bloccato"
	line "sul versante di"
	para "Naljo che aveva"
	line "fatto amicizia con"
	para "un piccolo"
	line "Larvitar e"
	para "iniziato"
	line "un'avventura"
	cont "nella regione."

	para "Quando scoprii che"
	line "eri tu, il mio"
	para "cuore si gonfiò"
	line "d'orgoglio!"

	para "Sapevo che"
	line "avresti superato"
	para "qualunque ostacolo"
	line "sul tuo cammino."

	para "Dovevo fidarmi che"
	line "avresti preso"
	para "decisioni sagge"
	line "senza bisogno"
	cont "della mia guida."

	para "Ora che sei qui a"
	line "sfidarmi per il"
	para "titolo, farò di"
	line "tutto perché tu"
	para "ti guadagni"
	line "questo onore."
	sdone

.battle_won_text
	ctxt "Straordinario!"

	para "Non c'è nessuno a"
	line "cui cederei il"
	para "titolo più"
	line "volentieri che"
	cont "a te!"
	done

.after_battle_text
	ctxt "I tuoi #mon"
	line "lottano"
	para "anticipando ogni"
	line "tuo comando,"
	para "fidandosi della"
	line "tua lettura del"
	cont "campo di lotta."

	para "Il tuo potenziale"
	line "è illimitato, e"
	para "crescerà mentre tu"
	line "e i tuoi #mon"
	para "invecchiate"
	line "insieme."

	para "E pensare che hai"
	line "battuto il tuo"
	para "vecchio così"
	line "giovane!"

	para "Andiamo subito"
	line "nella Sala"
	cont "d'Onore!"

	para "<...>"

	para "C'è qualcos'altro"
	line "che vuoi fare"
	cont "prima?"

	para "<...><...><...>"

	para "Beh<...>"
	line "OK."

	para "Per te questo e"
	line "altro."
	sdone

.family_gathering_text_1
	ctxt "Mamma: Oh! Che"
	line "avventura!"

	para "Che sollievo"
	line "riaverti a casa"
	cont "senza un graffio."

	para "E diventare"
	line "Campione di"
	cont "Rijon<...>"

	para "Sei proprio come"
	line "tuo padre!"
	sdone

.family_gathering_text_2
	ctxt "Lance: Sì,"
	line "<PLAYER> ha"
	para "imparato molto da"
	line "questa avventura."

	para "Avevo scordato le"
	line "mie origini di"
	cont "Naljo."

	para "Sono stato così"
	line "impegnato<...>"

	para "<...>ma devo fare il"
	line "possibile per"
	para "tenere Naljo al"
	line "sicuro."

	para "I guardiani stanno"
	line "ancora scoprendo"
	para "una Naljo a loro"
	line "estranea."

	para "Non voglio che"
	line "facciano del male"
	cont "a nessuno."

	para "Conosco persone a"
	line "Rijon che forse"
	cont "possono aiutarci."
	sdone

.family_gathering_text_3
	ctxt "Mamma: Molto"
	line "nobile da parte"
	cont "tua."

	para "Forse sei cambiato"
	line "davvero."
	sdone

.give_pass_text
	ctxt "Lance: Vediamoci a"
	line "Rijon appena"
	cont "puoi."

	para "Sarò alla"
	line "Centrale."

	para "Con questo pass"
	line "potrai prendere il"
	para "tunnel per"
	line "Rijon."
	sdone

.family_gathering_text_end
	ctxt "Lance: <PLAYER>."

	para "Fammi sapere"
	line "quando vuoi"
	para "visitare la Sala"
	line "d'Onore."

	para "Ma lo vedo<...>"

	para "<...>che non hai"
	line "nessuna fretta."

	para "Non c'è problema."

	para "Abbiamo tutto il"
	line "tempo del mondo<...>"
	sdone

.hall_of_fame_text
	ctxt "Tutti gli"
	line "Allenatori che"
	para "hanno avuto"
	line "l'onore di essere"
	para "Campioni di Rijon"
	line "sono registrati in"
	cont "questo computer."

	para "Ora tu, tesoro"
	line "mio, immortalerai"
	para "te e i #mon che"
	line "hanno lottato al"
	para "tuo fianco nella"
	line "storia della Lega"
	para "#mon di"
	line "Rijon."
	done

RijonLeagueLance_MapEventHeader:: db 0, 0

.Warps: db 1
	dummy_warp 19, 3

.CoordEvents: db 0

.BGEvents: db 0

.ObjectEvents: db 1
	person_event SPRITE_LANCE, 3, 3, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, RijonLeagueLance_Lance, -1
