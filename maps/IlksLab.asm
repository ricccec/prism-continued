IlksLab_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

IlksLabBookshelfFortran:
	ctxt "<PLAYER> apre un"
	line "libro sul ripiano"
	cont "più alto<...>"

	para "<``>Buone pratiche"
	line "Fortran<''>"
	done

IlksLabBookshelfKalos:
	ctxt "<PLAYER> apre un"
	line "libro a caso<...>"

	para "<``>Perché non"
	line "studiare a"
	cont "Kalos?<''>"
	done

IlksLabBookshelfFairyTales:
	ctxt "<PLAYER> trova un"
	line "vecchio libro"
	cont "pieno di"
	cont "polvere<...>"

	para "<``>Fiabe di Naljo"
	line "- con"
	cont "Varaneous<''>"
	done

IlksLabBookshelfSpeakNormally:
	ctxt "<PLAYER> apre un"
	line "libro molto"
	cont "consumato<...>"

	para "<``>Come parlare in"
	line "modo normale senza"
	cont "infastidire<''>"
	done

IlksLabComputer:
	jumptext .text

.text
	ctxt "C'è aperto un"
	line "motore di ricerca."

	para "Pare che il"
	line "professore"
	para "cercasse il"
	line "proprio nome in"
	cont "continuazione."
	done

IlksLabProfIlk:
	checkevent EVENT_MET_ILK_PRE
	sif false, then
		setevent EVENT_MET_ILK_PRE
		setevent EVENT_CAPER_SHOVELING_SNOW
		showtext .initial_self_speech
		pause 16
		showemote EMOTE_SHOCK, $2, 16
		pause 16
		jumptextfaceplayer .first_encounter_text
	sendif
	faceplayer
	opentext
	checkevent EVENT_RIVAL_ROUTE_69
	sif false
		jumptext .waiting_for_brother_text
	checkevent EVENT_MET_ILK
	sif false, then
		writetext .after_saving_brother_text
		setflag ENGINE_POKEDEX
		writetext .got_pokedex_text
		playwaitsfx SFX_DEX_FANFARE_230_PLUS
		waitbutton
		setevent EVENT_MET_ILK
		jumptext .pokedex_explanation_text
	sendif
	; if no Electron Badge, the player does not have Fly either, so the Electron Badge check is redundant
	checkevent EVENT_GOT_HM02
	sif false
		jumptext IlksLab_HowsMyLarvitarText
	; after Electron Badge
	checkevent EVENT_RIJON_LEAGUE_WON
	sif true
		jumptext .became_champion_text
	checkevent EVENT_ILK_EARTHQUAKE
	sif true
		jumptext .already_explained_earthquakes_text
	setevent EVENT_ILK_EARTHQUAKE
	jumptext .earthquake_explanation_text

.initial_self_speech
	ctxt "<...>"

	para "<...>Hm, sì<...>"

	para "<...>Sì, ha"
	line "senso<...>"

	para "Dovrei avere un"
	line "libro sulle"
	para "leggende di Naljo"
	line "da qualche"
	cont "parte<...>"
	sdone

.first_encounter_text
	ctxt "<...>!"

	para "Cosa, che c'è?"

	para "Tu chi sei?"

	para "Chi sono io?"

	para "Ma come, sono il"
	line "Professor Ilk!"

	para "Il massimo"
	line "studioso di"
	cont "#mon della"
	cont "regione!"

	para "<...>"

	para "Oh, quello è il"
	line "mio Larvitar!"

	para "Non lo trovavo"
	line "da nessuna parte."

	para "Strano: Larvitar"
	line "sembra essersi"
	para "affezionato a"
	line "te."

	para "<...>"

	para "<...>Mi scoccia"
	line "chiedertelo,"
	cont "ma<...>"

	para "<...>mi faresti un"
	line "favore?"

	para "Va' a vedere come"
	line "sta mio fratello."

	para "Non risponde al"
	line "telefono e sono"
	cont "preoccupato."

	para "Vive a nord di"
	line "qui, sul Percorso"
	cont "69."

	para "Porta con te il"
	line "mio Larvitar, non"
	cont "si sa mai."
	done

.waiting_for_brother_text
	ctxt "Controlla che mio"
	line "fratello stia"
	cont "bene, ti prego."

	para "È sul Percorso"
	line "69, a nord di"
	cont "qui."
	done

.after_saving_brother_text
	ctxt "<PLAYER>!"

	para "Grazie per aver"
	line "salvato mio"
	cont "fratello!"

	para "Mi ha chiamato e"
	line "non la smetteva"
	para "di raccontare di"
	line "come hai battuto"
	para "quel pazzo col"
	line "mio Larvitar!"

	para "Sai una cosa?"

	para "Tieniti il mio"
	line "Larvitar."

	para "Anzi, prendi"
	line "anche questa"
	para "comoda"
	line "invenzione."
	prompt

.got_pokedex_text
	ctxt "<PLAYER> ottiene"
	line "il #dex!"
	done

.pokedex_explanation_text
	ctxt "Ecco un #dex."

	para "Registra tutti i"
	line "#mon che vedi"
	cont "e catturi!"

	para "Forma una squadra"
	line "e vedi se puoi"
	para "proseguire il"
	line "lascito di tuo"
	cont "padre!"
	done

.became_champion_text
	ctxt "<PLAYER>!"

	para "Abbiamo saputo la"
	line "bella notizia!"

	para "Sei al vertice"
	line "della Lega di"
	cont "Rijon!"

	para "Non mi stupisce"
	line "affatto."

	para "Come dicevo, il"
	line "talento per i"
	para "#mon scorre nel"
	line "tuo sangue!"

	para "Se cerchi altre"
	line "lotte, prova a"
	para "visitare la"
	line "regione di Rijon."

	para "C'è un tunnel a"
	line "nord di qui che"
	cont "porta a Rijon."

	para "In bocca al lupo,"
	line "ci conto!"
	done

.earthquake_explanation_text
	ctxt "Oh, <PLAYER>!"

	para "È passato un po'"
	line "dal nostro primo"
	cont "incontro, vero?"

	para "C'è una cosa di"
	line "cui ti devo"
	cont "parlare."

	para "Di recente c'è"
	line "stata un'ondata"
	para "di brutti"
	line "terremoti."

	para "Secondo il"
	line "laboratorio di"
	para "paleosismologia"
	line "di Hayward, non"
	para "sono terremoti"
	line "autentici."

	para "Il primo terremoto"
	line "strano colpì"
	para "Fiordoropoli, in"
	line "Johto: non fu"
	para "circa cinque anni"
	line "fa?"

	para "È lo stesso tipo"
	line "di scossa che ti"
	para "ha intrappolato"
	line "in Naljo<...>"

	para "La mia unica"
	line "pista è una città"
	para "sotterranea piena"
	line "di minatori e"
	cont "geologi."

	para "Potrebbe essere"
	line "legata ai sismi"
	para "che terrorizzano"
	line "Naljo."

	para "La città"
	line "sotterranea è da"
	para "qualche parte a"
	line "sud di Torenia"
	cont "City."

	para "Devi scendere"
	line "laggiù e"
	para "indagare su"
	line "queste scosse"
	cont "artificiali."

	para "<...>"

	para "Oh, sei passato"
	line "da Torenia City"
	cont "da poco?"

	para "<...>"

	para "Capisco."

	para "Avviserò la"
	line "guardia del piano"
	para "e ti lascerà"
	line "passare."
	done

.already_explained_earthquakes_text
	ctxt "Indaga sui"
	line "disordini in"
	para "corso nella città"
	line "sotterranea."
	done

IlksLab_HowsMyLarvitarText:
	ctxt "Come se la passa"
	line "il mio vecchio"
	cont "Larvitar?"

	para "Spero stia bene!"
	done

IlksLabPhillip:
	checkevent EVENT_MET_ILK_PRE
	sif false
		jumptextfaceplayer .not_met_ilk_yet_text
	checkevent EVENT_RIVAL_ROUTE_69
	sif false
		jumptextfaceplayer .waiting_for_brother_in_law_text
	checkevent EVENT_MET_ILK
	sif false
		jumptextfaceplayer .after_saving_brother_in_law_text
	checkevent EVENT_RIJON_LEAGUE_WON
	sif true
		jumptextfaceplayer .after_beating_league_text
	jumptextfaceplayer .after_receiving_dex_text

.not_met_ilk_yet_text
	ctxt "Oh, salve."

	para "Posso aiutarti?"

	para "<...>"

	para "Immagino tu sia"
	line "qui per il"
	cont "professore."

	para "Al momento è"
	line "nell'altra"
	cont "stanza."
	done

.waiting_for_brother_in_law_text
	ctxt "Ti ha chiesto di"
	line "andare dove?"

	para "Non prenderla"
	line "male, ma mandare"
	para "da un parente"
	line "qualcuno appena"
	para "conosciuto non mi"
	line "pare molto"
	cont "furbo."

	para "Mio cognato non"
	line "risponde mai al"
	para "telefono. Perché"
	line "ora è diventato"
	para "un problema così"
	line "grosso?"
	done

.after_saving_brother_in_law_text
	ctxt "Cosa?"

	para "È terribile!"

	para "Lo sapevo che non"
	line "doveva trasferirsi"
	para "in capo al"
	line "mondo."

	para "Dovresti avvisare"
	line "il professore."
	done

.after_receiving_dex_text
	ctxt "So che a volte è"
	line "difficile parlare"
	para "con mio"
	line "marito."

	para "Ma in fondo è"
	line "davvero gentile e"
	cont "premuroso."

	para "Lui crede nelle"
	line "persone."

	para "Ha riposto la sua"
	line "fiducia in te."

	para "Ti prego, rendilo"
	line "fiero."
	done

.after_beating_league_text
	ctxt "Sappiamo che hai"
	line "vinto la Lega di"
	cont "Rijon!"

	para "<PLAYER>,"
	line "congratulazioni."

	para "Hector<...> cioè, mio"
	line "marito era al"
	para "settimo cielo"
	line "alla notizia."

	para "L'hai reso"
	line "davvero fiero."

	para "Non hai idea di"
	line "quanto fosse"
	para "bello vederlo"
	line "così felice."

	para "Grazie di cuore!"
	done

IlksLab_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $b, $4, 5, CAPER_RIDGE
	warp_def $b, $5, 5, CAPER_RIDGE

.CoordEvents
	db 0

.BGEvents
	db 8
	signpost 1, 6, SIGNPOST_JUMPSTD, difficultbookshelf
	signpost 1, 7, SIGNPOST_JUMPSTD, difficultbookshelf
	signpost 1, 8, SIGNPOST_JUMPSTD, difficultbookshelf
	signpost 9, 6, SIGNPOST_TEXT, IlksLabBookshelfFortran
	signpost 9, 7, SIGNPOST_TEXT, IlksLabBookshelfKalos
	signpost 9, 8, SIGNPOST_TEXT, IlksLabBookshelfFairyTales
	signpost 9, 9, SIGNPOST_TEXT, IlksLabBookshelfSpeakNormally
	signpost 2, 4, SIGNPOST_UP, IlksLabComputer

.ObjectEvents
	db 3
	person_event SPRITE_ILK, 2, 6, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, IlksLabProfIlk, EVENT_MET_ILK
	person_event SPRITE_ILK, 3, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, IlksLabProfIlk, EVENT_NOT | EVENT_MET_ILK
	person_event SPRITE_R_TAMER,  9,  1, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, IlksLabPhillip, -1
