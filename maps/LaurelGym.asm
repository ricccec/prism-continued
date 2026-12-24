LaurelGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

LaurelGymPrincessStatues:
	ctxt "La Principessa"
	line "Brooklyn!"
	done

LaurelGymLeader:
	faceplayer
	checkevent EVENT_POKEONLY_TOTODILE
	sif false
		jumptext .totodile_missing_text
	checkevent EVENT_LAUREL_CITY_GOT_TOTODILE
	sif true
		jumptext .player_got_totodile_text
	checkflag ENGINE_CHARMBADGE
	sif true
		jumptext .after_badge_text
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	loadtrainer BROOKLYN, 1
	startbattle
	reloadmapafterbattle
	setflag ENGINE_CHARMBADGE
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	special RestartMapMusic
	writetext .after_battle_text
	givetm TM_ATTRACT + RECEIVED_TM
	setevent EVENT_MAN_BLOCKING_MAGIKARP_CAVERNS
	closetextend

.totodile_missing_text
	ctxt "EHI!"

	para "Chi ti ha detto"
	line "che puoi entrare?"

	para "<...>"

	para "COSA?"

	para "<``>Sii gentile?<''>"

	para "Il mio piccolo è"
	line "SPARITO, mostro!"

	para "<...>"

	para "Per piccolo"
	line "intendo il mio"
	cont "Totodile."

	para "Niente lotte"
	line "finché il mio"
	para "piccolo non"
	line "torna da me."

	para "Vuoi la mia"
	line "Medaglia?"

	para "Allora vai a"
	line "cercare il mio"
	cont "dolce Totodile."

	para "SUBITO!"
	done

.player_got_totodile_text
	ctxt "IL MIO TOTODILE È"
	line "SPARITO DI NUOVO!"

	para "<...>"

	para "Come sarebbe,"
	line "<``>non mi aiuterai"
	cont "a cercarlo<''>?"

	para "FUORI!"
	done

.after_badge_text
	ctxt "Ora scusami, devo"
	line "mettere i vestiti"
	para "al mio adorato"
	line "piccolo Totodile!"
	done

.before_battle_text
	ctxt "Grazie per aver"
	line "trovato il mio"
	cont "dolce Totodile!"

	para "Dopo lo truccherò"
	line "per farlo tutto"
	para "bello e lo terrò"
	line "in braccio tutto"
	cont "il giorno!"

	para "Ah, già, vuoi la"
	line "mia Medaglia?"

	para "E va bene,"
	line "facciamolo."

	para "Sono Brooklyn e"
	line "alleno #mon di"
	cont "tipo Folletto."

	para "Sono così"
	line "adorabili che non"
	para "resisto a questo"
	line "tipo!"
	prompt

.battle_won_text
	ctxt "Va bene, va bene,"
	line "mi hai battuta."

	para "Tieni, prenditi"
	line "questo pezzo di"
	cont "metallo."
	done

.got_badge_text
	ctxt "<PLAYER> ottiene"
	line "la Medaglia"
	cont "Fascino!"
	done

.after_battle_text
	ctxt "Chissà perché, la"
	line "Medaglia Fascino"
	para "permette ai tuoi"
	line "#mon di usare"
	para "Forza fuori dalla"
	line "lotta."

	para "E siccome sono un"
	line "angioletto, ti"
	para "regalo anche"
	line "questo."
	sdone

LaurelGym_Trainer_1:
	trainer EVENT_LAUREL_GYM_TRAINER_1, CHEERLEADER, 2, .before_battle_text, .battle_won_text

	ctxt "La tua reputazione"
	line "qui è finita!"
	done

.before_battle_text
	ctxt "Una lotta con me!"

	para "Che fortuna!"
	done

.battle_won_text
	ctxt "Hai chiuso con"
	line "noi per sempre."
	done

LaurelGym_Trainer_2:
	trainer EVENT_LAUREL_GYM_TRAINER_2, CHEERLEADER, 1, .before_battle_text, .battle_won_text

	ctxt "Ok, cioè<...>"

	para "Vabbè, come vuoi."
	done

.before_battle_text
	ctxt "È da maleducati"
	line "entrare qui senza"
	cont "preavviso."
	done

.battle_won_text
	ctxt "Che totale"
	line "mancanza di"
	cont "rispetto."
	done

LaurelGymGuide:
	faceplayer
	opentext
	checkevent EVENT_POKEONLY_TOTODILE
	sif false
		jumptext .initial_intro_text
	checkevent EVENT_LAUREL_CITY_GOT_TOTODILE
	sif true
		jumptext .player_got_totodile_text
	jumptext .after_saving_totodile_text

.after_saving_totodile_text
	ctxt "Meno male che hai"
	line "salvato il suo"
	cont "Totodile."

	para "I suoi piagnistei"
	line "mi davano il mal"
	para "di testa, e qui"
	line "mi pagano poco."
	done

.initial_intro_text
	ctxt "Ehilà!"

	para "Brooklyn è la"
	line "Capopalestra qui."

	para "Sa essere rumorosa"
	line "e fastidiosa se le"
	para "cose non vanno"
	line "come vuole lei."

	para "<...>"

	para "Oh, ti serve la"
	line "sua Medaglia?"
	cont "Accidenti<...>"

	para "Ha dei problemi"
	line "personali, e io"
	cont "ne so poco."

	para "So solo che negli"
	line "ultimi mesi in"
	para "città ci sono"
	line "stati dei"
	cont "rapimenti."

	para "Qualcuno dice che"
	line "uno dei rapitori"
	para "sembrava uno"
	line "scienziato."

	para "Un altro ha visto"
	line "una figura oscura"
	para "portare il suo"
	line "#mon verso la"
	para "foresta a sud"
	line "della città."

	para "Ti conviene"
	line "cercare lì<...>"
	done

.player_got_totodile_text
	ctxt "Oh no, non di"
	line "nuovo<...>"
	done

LaurelGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $11, $8, 8, LAUREL_CITY
	warp_def $11, $9, 8, LAUREL_CITY

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 3, 4, SIGNPOST_TEXT, LaurelGymPrincessStatues
	signpost 3, 13, SIGNPOST_TEXT, LaurelGymPrincessStatues

.ObjectEvents
	db 4
	person_event SPRITE_WHITNEY, 2, 9, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, LaurelGymLeader, -1
	person_event SPRITE_CHEERLEADER, 6, 4, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 1, LaurelGym_Trainer_1, -1
	person_event SPRITE_CHEERLEADER, 10, 13, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 1, LaurelGym_Trainer_2, -1
	person_event SPRITE_GYM_GUY, 12, 8, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, LaurelGymGuide, -1
