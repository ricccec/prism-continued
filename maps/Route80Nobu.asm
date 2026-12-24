Route80Nobu_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route80Nobu_Nobu:
	faceplayer
	opentext
	checkevent EVENT_VARANEOUS_REVIVED
	sif false
		jumptext .before_varaneous_revives_text
	checkevent EVENT_NOBU_EXPLAINS_PROTECTORS
	sif true
		jumptext .already_explained_text
	writetext .explanation_text_1
	writetext .explanation_text_2
	writetext .explanation_text_3
	writetext .explanation_text_4
	writetext .explanation_text_5
	writetext .explanation_text_6
	writetext .explanation_text_7
	writetext .explanation_text_8
	setevent EVENT_NOBU_EXPLAINS_PROTECTORS
	jumptext .after_explanation_text

.before_varaneous_revives_text
	ctxt "Muoviti!"

	para "Torna al sentiero"
	line "dove mi hai"
	para "trovato e ferma"
	line "il risveglio."

	para "Non c'è tempo da"
	line "perdere!"
	done

.explanation_text_1
	ctxt "Siamo nei guai, e"
	line "ci serve il tuo"
	cont "aiuto."

	para "Vedi, Lance è la"
	line "reincarnazione del"
	cont "Messaggero."
	sdone

.explanation_text_2
	ctxt "<...>Mmm, chi era il"
	line "Messaggero?"

	para "Beh<...> lascia che"
	line "cominci proprio"
	cont "dall'inizio."

	para "Millenni fa Naljo"
	line "era una regione"
	para "isolata, per"
	line "volere dei"
	cont "Guardiani."

	para "Varaneous creò"
	line "Naljo a immagine"
	para "del suo ambiente"
	line "ideale."

	para "Voleva una"
	line "comunità dai"
	cont "saldi valori,"
	para "dove umani e"
	line "#mon fossero"
	para "liberi dai mali"
	line "che covavano"
	cont "fuori da Naljo."

	para "A ogni Guardiano"
	line "fu affidata"
	cont "un'isola da"
	para "governare."

	para "Governavano in"
	line "modi diversi, ma"
	para "il patto era che"
	line "il resto del"
	para "mondo non toccasse"
	line "i nativi di Naljo."

	para "Invece di lottare"
	line "per le differenze,"
	para "tutti avrebbero"
	line "collaborato per"
	cont "risolvere i guai."
	sdone

.explanation_text_3
	ctxt "I nomi dei 4"
	line "Guardiani erano"

	para "Varaneous,"

	para "Raiwato,"

	para "Libabeel,"

	para "e Fambaco."

	para "Ogni Guardiano"
	line "aveva una sfera,"
	para "che conteneva la"
	line "fonte stessa dei"
	cont "suoi poteri."

	para "Raiwato vegliava"
	line "dall'alto sulla"
	cont "sua zona,"
	para "per tenere tutti"
	line "lontani dai"
	cont "guai."
	sdone

.explanation_text_4
	ctxt "Fambaco, Guardiano"
	line "della natura"
	cont "stessa,"
	para "vietava ogni"
	line "intervento in"
	para "certe aree della"
	line "regione."

	para "Capiva il bisogno"
	line "di #mon"
	cont "domestici,"
	para "e apprezzava il"
	line "legame tra un"
	para "umano e i suoi"
	line "#mon."

	para "Ma voleva che la"
	line "natura seguisse il"
	para "suo corso, senza"
	line "inutili ingerenze."
	sdone

.explanation_text_5
	ctxt "Libabeel, il più"
	line "ostile di tutti,"
	cont "controllava il"
	para "mare attorno a"
	line "Naljo."

	para "Gli esploratori"
	line "che si accostavano"
	para "alle coste di"
	line "Naljo di rado"
	para "tornavano a casa"
	line "vivi."
	sdone

.explanation_text_6
	ctxt "E infine c'è"
	line "Varaneous, che"
	para "hai incontrato"
	line "poco fa."

	para "Ai tempi in cui"
	line "Varaneous solcava"
	cont "la Terra,"
	para "gli stranieri così"
	line "folli da venire"
	para "nella nostra terra"
	line "finivano ridotti"
	para "in cenere dalle"
	line "sue possenti"
	cont "fiamme."

	para "Chi sceglieva la"
	line "coraggiosa via"
	cont "della fuga,"
	para "si ritrovava sulla"
	line "schiena i marchi"
	para "ustionanti del suo"
	line "sguardo carico"
	cont "d'odio."

	para "Nemmeno i #mon"
	line "erano al riparo"
	cont "dalla sua ira."
	sdone

.explanation_text_7
	ctxt "Il Messaggero"
	line "aveva il compito"
	para "di riferire i"
	line "messaggi dei"
	cont "Guardiani alla"
	para "comunità."

	para "Era l'unico umano"
	line "fidato per quei"
	cont "leggendari,"
	para "ma<...> i Guardiani"
	line "gli tacevano che"
	para "uccidevano"
	line "chiunque provasse"
	cont "a entrare."

	para "Però<...>"

	para "Quando lo scoprì,"
	line "rubò le potenti"
	para "sfere e le nascose"
	line "per la regione."

	para "Senza le sfere, i"
	line "Guardiani, ormai"
	para "impotenti, caddero"
	line "in un sonno di"
	cont "secoli."

	para "Ma se una sfera si"
	line "avvicina troppo a"
	para "un Guardiano, lui"
	line "ne attinge il vero"
	cont "potere."

	para "Ora Varaneous è"
	line "sveglio, e di"
	para "certo sveglierà"
	line "gli altri"
	cont "Guardiani."
	sdone

.explanation_text_8
	ctxt "L'uomo in rosso"
	line "credeva, folle,"
	para "che bastasse"
	line "essere discendente"
	para "per domare la"
	line "creatura."

	para "E invece!"

	para "Tu sei l'ultima"
	line "discendenza nota"
	cont "del Messaggero."

	para "Beh, a parte tuo"
	line "padre, s'intende."

	para "Tuo padre potrebbe"
	line "salvarci davvero<...>"

	para "Però."

	para "Tuo padre non sa"
	line "quale potere abbia"
	cont "su Naljo."

	para "Non saprebbe"
	line "gestirlo."

	para "Ormai è ossessio-"
	line "nato da fama e"
	cont "fortuna;"
	para "da lì non lo"
	line "smuove nessuno."

	para "Tu, che sei del"
	line "suo sangue, sei"
	para "l'unica speranza"
	line "di Naljo di domare"
	cont "i Guardiani."
	sdone

.after_explanation_text
	ctxt "A nord c'è un"
	line "faro, e un mio"
	para "caro amico ne ha"
	line "la custodia."

	para "Forse ha visto"
	line "dov'è andato poi"
	cont "Varaneous."

	para "Trova il modo di"
	line "salire a nord."
	done

.already_explained_text
	ctxt "A questo punto"
	line "speriamo solo che"
	para "i Guardiani non"
	line "feriscano altri."
	done

Route80Nobu_Aggron:
	faceplayer
	opentext
	checkevent EVENT_RESCUED_NOBU
	sif true
		writetext .cry_text
	cry AGGRON
	sif true
		endtext
	writetext .found_aggron_text
	checkcode VAR_PARTYCOUNT
	sif =, 6
		jumptext .party_full_text
	special SpecialGiveNobusAggron
	disappear 3
	writetext .joined_party_text
	playwaitsfx SFX_FANFARE_2
	setevent EVENT_NOBUS_AGGRON_IN_PARTY
	closetextend

.cry_text
	ctxt "Aggron: Groar!"
	done

.found_aggron_text
	ctxt "Questo #mon"
	line "sembra in pena."

	para "Ti tira il piede"
	line "con aria d'attesa<...>"

	para "Che voglia venire"
	line "con te?"
	sdone

.joined_party_text
	ctxt "Aggron si unisce"
	line "alla squadra!"
	done

.party_full_text
	ctxt "Non può unirsi a"
	line "te se la squadra"
	cont "è già piena."
	done

Route80Nobu_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $3, 3, ROUTE_80
	warp_def $7, $4, 3, ROUTE_80

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_SAGE, 3, 2, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, Route80Nobu_Nobu, EVENT_NOT | EVENT_NOBU_IN_HOUSE
	person_event SPRITE_AGGRON, 2, 5, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, Route80Nobu_Aggron, EVENT_NOBUS_AGGRON_IN_PARTY
