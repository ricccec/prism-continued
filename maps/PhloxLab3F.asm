PhloxLab3F_MapScriptHeader::

.Triggers: db 0

.Callbacks: db 0

PHLOX_LAB_CEO EQU 2
PHLOX_LAB_OFFICER EQU 6
PHLOX_LAB_BLACK_PATROLLER EQU 7

PhloxLabHiddenItem_2:
	opentext
	checkevent EVENT_PHLOX_LAB_HIDDENITEM_UP_GRADE
	sif false, then
		setevent EVENT_PHLOX_LAB_HIDDENITEM_UP_GRADE
		verbosegiveitem UP_GRADE
		waitbutton
		closetextend
	selse
		farjumptext TrashCanText
		waitbutton
		closetextend
	sendif

PhloxLabF3CEO:
	faceplayer
	showtext .introduction_text
	checkcode VAR_FACING
	sif =, LEFT, then
		applymovement PLAYER, .player_moves_down
		spriteface PHLOX_LAB_CEO, DOWN
		spriteface PLAYER, UP
	sendif
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer SCIENTIST, 13
	startbattle
	reloadmapafterbattle
	playmapmusic
	appear PHLOX_LAB_OFFICER
	appear PHLOX_LAB_BLACK_PATROLLER
	follow PHLOX_LAB_OFFICER, PHLOX_LAB_BLACK_PATROLLER
	applymovement PHLOX_LAB_OFFICER, .officer_walks_up
	stopfollow
	spriteface PHLOX_LAB_BLACK_PATROLLER, RIGHT
	applymovement PLAYER, .player_moves_right
	spriteface PLAYER, LEFT
	applymovement PHLOX_LAB_OFFICER, .officer_and_patroller_walk_right
	applymovement PHLOX_LAB_BLACK_PATROLLER, .officer_and_patroller_walk_right
	spriteface PHLOX_LAB_OFFICER, RIGHT
	opentext
	writetext .officer_appears_text
	spriteface PHLOX_LAB_OFFICER, DOWN
	writetext .officer_talks_to_black_text
	writetext .black_talks_text
	spriteface PHLOX_LAB_OFFICER, RIGHT
	writetext .officer_talks_to_player_text
	special ClearBGPalettes
	disappear PHLOX_LAB_OFFICER
	disappear PHLOX_LAB_BLACK_PATROLLER
	disappear PHLOX_LAB_CEO
	disappear 3
	disappear 4
	disappear 5
	special Special_ReloadSpritesNoPalettes
	playwaitsfx SFX_EXIT_BUILDING
	reloadmap
	setevent EVENT_PHLOX_LAB_CEO
	clearevent EVENT_PHLOX_LAB_OFFICER_VISIBLE
	end

.officer_and_patroller_walk_right
	step_right
	step_right
.player_moves_right
	step_right
	step_end

.player_moves_down
	step_down
	step_left
	step_end

.officer_walks_up
	step_up
	step_up
	step_up
	step_up
	step_end

.introduction_text
	ctxt "Dunque eccoti qui."

	para "Un bambino non può"
	line "capire i mille"
	para "fattori che fanno"
	line "andare avanti il"
	cont "mondo."

	para "Non capisce quanto"
	line "poco si ottenga"
	para "restando attaccati"
	line "a ideali così"
	para "deboli e"
	line "meschini."

	para "Da giovane credevo"
	line "che per migliorare"
	para "i #mon servisse"
	line "capirne l'indivi-"
	para "dualità: decisi"
	line "quindi di clonarli"
	para "per dimostrare la"
	line "mia ipotesi."

	para "Purtroppo, dopo"
	line "l'incidente che"
	para "creò Mewtwo, la"
	line "clonazione #mon"
	para "fu vietata e il"
	line "lavoro di una vita"
	para "mi fu portato"
	line "via."

	para "Volevo scoprire la"
	line "forza nell'indivi-"
	para "dualità dei"
	line "#mon."

	para "Eppure fu la forza"
	line "di un #mon solo"
	para "a togliermi tutto"
	line "ciò che avevo"
	para "costruito nella"
	line "vita."

	para "Da allora mi sono"
	line "dedicato a creare"
	para "un'azienda di"
	line "ricerca medica"
	para "votata al"
	line "progresso tramite"
	para "il potenziamento"
	line "genetico completo"
	para "di tutti i"
	line "#mon."

	para "Puoi non condivi-"
	line "dere ciò che"
	para "faccio, ma sono"
	line "gli uomini come me"
	para "a far progredire"
	line "il mondo, sempre."

	para "Per noi i #mon"
	line "sono solo arnesi!"

	para "Lotta con me e"
	line "conoscerai la"
	para "superiorità dei"
	line "#mon alterati"
	cont "geneticamente!"
	sdone

.battle_won_text
	text "No!"
	done

.officer_appears_text
	ctxt "Bene, bene, ci"
	line "rincontriamo,"
	cont "giovane amico."

	para "Di nuovo hai"
	line "fatto tu il lavoro"
	cont "della polizia."

	para "Scommetto che"
	line "qualcuno di"
	para "dentro ti passa"
	line "informazioni"
	cont "riservate."
	sdone

.officer_talks_to_black_text
	ctxt "Comunque qui hai"
	line "fatto un gran bel"
	cont "lavoro, ragazzo."

	para "Davvero notevole."

	para "Grazie a te,"
	line "questa azienda"
	para "pagherà multe"
	line "salate e tutti i"
	para "coinvolti si"
	line "faranno anche un"
	para "bel po' di"
	line "galera."
	sdone

.black_talks_text
	ctxt "Black: E i #mon"
	line "saranno riabili-"
	para "tati e restituiti"
	line "ai loro Allenatori"
	cont "originali."
	sdone

.officer_talks_to_player_text
	ctxt "Agente: Sai, però,"
	line "tu sei evaso da"
	cont "Saxifrage."

	para "Se non ci avessi"
	line "aiutato, saresti"
	cont "già di nuovo lì."

	para "Ma visto l'aiuto"
	line "nelle nostre"
	cont "indagini,"
	para "ti concedo la"
	line "grazia piena."

	para "Ora che il caso è"
	line "chiuso, posso"
	para "tornare a fare ciò"
	line "che amo, a casa"
	cont "mia."

	para "Cioè l'unico e"
	line "solo Capopalestra"
	cont "di Spurge City."

	para "Sono certo che"
	line "presto passerai a"
	cont "trovarmi."

	para "E la prossima"
	line "volta preparati a"
	para "una lotta dura:"
	line "non lascio salire"
	para "chiunque alla Lega"
	line "di Rijon a sfog-"
	para "giare la mia"
	line "preziosa"
	cont "medaglia."
	sdone

PhloxLabF3Trainer1:
	trainer EVENT_PHLOX_LAB_F3_TRAINER_1, SCIENTIST, 10, .before_battle_text, .battle_won_text

	ctxt "Lottare non fa per"
	line "me, davvero."

	para "Ma quelli più"
	line "avanti sanno il"
	cont "fatto loro."
	done

.before_battle_text
	ctxt "Da quando gestisco"
	line "io i conti, metto"
	para "da parte un po' di"
	line "soldi in nero per"
	para "me, quindi sono a"
	line "posto."
	done

.battle_won_text
	ctxt "Hai davanti il"
	line "nuovo Exe-gutivo"
	cont "degli Exeggutor!"
	done

PhloxLabF3Trainer2:
	trainer EVENT_PHLOX_LAB_F3_TRAINER_2, SCIENTIST, 11, .before_battle_text, .battle_won_text

	ctxt "Non è questo che"
	line "voglio fare nella"
	cont "vita, davvero."
	done

.before_battle_text
	ctxt "Non ho tempo per"
	line "queste cose."

	para "Ho ancora un sacco"
	line "di cartellini da"
	cont "archiviare."
	done

.battle_won_text
	ctxt "Va bene, darò le"
	line "dimissioni<...>"
	done

PhloxLabF3Trainer3:
	trainer EVENT_PHLOX_LAB_F3_TRAINER_3, SCIENTIST, 12, .before_battle_text, .battle_won_text

	ctxt "Dovevo aspettare"
	line "che battessi prima"
	cont "il CEO, eh."
	done

.before_battle_text
	ctxt "Che bello, stai"
	line "conquistando"
	cont "l'azienda per me."

	para "Qualcuno doveva"
	line "farlo, e appena"
	para "avrai finito io"
	line "sbucherò a rubarti"
	cont "la vittoria!"
	done

.battle_won_text
	ctxt "Pazienza<...>"
	done

PhloxLabJournal_13:
	jumptext .text

.text
	ctxt "25 mag 1999"
	line "L'ex benefattore"
	cont "si è rifatto vivo."

	para "Dice di sperimen-"
	line "tare onde radio"
	para "per indurre"
	line "l'evoluzione."

	para "Premessa molto"
	line "interessante."

	para "Manderà altri"
	line "soggetti e i suoi"
	para "dati in cambio"
	line "di alcuni dei"
	para "nostri #mon"
	line "potenziati."

	para "E ci ha garantito"
	line "anni e anni di"
	cont "fondi!"

	para "Tempi davvero"
	line "entusiasmanti."
	done

PhloxLabJournal_14:
	jumptext .text

.text
	ctxt "19 ago 2000"
	line "Mogania tace."
	para "Causa non"
	line "determinata."

	para "Ricevuti gli"
	line "ultimi soggetti,"
	para "gli esperimenti"
	line "sono iniziati."

	para "Risultati ottimi"
	line "finora col metodo"
	cont "radio."
	done

PhloxLabJournal_15:
	jumptext .text

.text
	ctxt "13 mag 2005"
	line "I fondi sono quasi"
	cont "esauriti."

	para "Il n. 05 propone"
	line "di rifornirci"
	para "dalla popolazione"
	line "locale."

	para "Dice che a nessuno"
	line "importa di questo"
	para "posto, ergo nessu-"
	line "no verrà cercato."

	para "Logica solida."
	line "Si procede."
	done

PhloxLabJournal_16:
	jumptext .text

.text
	ctxt "20 lug 2009"
	line "Finalmente ci ha"
	para "contattato un"
	line "nuovo gruppo."

	para "Hanno proposto"
	line "un'alleanza."

	para "Possono finanziar-"
	line "ci e procurare"
	para "anche i soggetti"
	line "per i test."

	para "In cambio dei"
	line "nostri #mon"
	cont "potenziati."

	para "Abbiamo accettato."
	line "La produzione"
	cont "parte subito."
	done

PhloxLabJournal_17:
	jumptext .text

.text
	ctxt "1 gen 2010"
	line "Consegnati 6 Eevee"
	para "potenziati,"
	line "prodotti con"
	para "entrambi i"
	line "metodi."

	para "Rendono tutti in"
	line "modo eccezionale!"

	para "La materia prima"
	line "non ci mancherà"
	cont "più."

	para "Il progetto è"
	line "finalmente"
	cont "perfezionato."

	para "Diventeremo"
	line "ricchi!"
	done

PhloxLabJournal_18:
	jumptext .text

.text
	ctxt "La data di questo"
	line "diario è recente;"
	para "sembra che non sia"
	line "ancora stato"
	cont "finito<...>"

	para "<...>"

	para "Qualcuno è entrato"
	line "nel laboratorio e"
	para "ha liberato i"
	line "soggetti migliori!"

	para "Le strutture hanno"
	line "subìto gravi"
	cont "danni."

	para "Temo che ciò che è"
	line "successo agli"
	para "altri laboratori"
	line "negli anni stia"
	para "infine capitando"
	line "anche a noi."

	para "Non permetterò che"
	line "i nostri sforzi"
	cont "siano stati vani!"

	para "Ho appena inviato"
	line "copie di piani,"
	para "progetti e ricer-"
	line "che a chiunque sia"
	cont "raggiungibile."

	para "Finiranno ciò che"
	line "abbiamo iniziato,"
	para "per il bene"
	line "dell'umanità!"

	para "Anche se mi arres-"
	line "teranno, nessuna"
	para "prova potrà"
	line "incastrarmi."

	para "Non è che i sog-"
	line "getti possano par-"
	para "lare (ormai non"
	line "più), e anche se"
	para "potessero, chi mai"
	line "ci credereb-"

	para "<...>"

	para "Il testo finisce"
	line "qui."
	done

PhloxLab3F_MapEventHeader:: db 0, 0

.Warps: db 1
	warp_def 16, 16, 2, PHLOX_LAB_2F

.CoordEvents: db 0

.BGEvents: db 7
	signpost  1, 13, SIGNPOST_READ, PhloxLabHiddenItem_2
	signpost 16, 13, SIGNPOST_UP, PhloxLabJournal_13
	signpost 16,  9, SIGNPOST_UP, PhloxLabJournal_14
	signpost  8,  3, SIGNPOST_UP, PhloxLabJournal_15
	signpost  4,  3, SIGNPOST_UP, PhloxLabJournal_16
	signpost  8, 13, SIGNPOST_UP, PhloxLabJournal_17
	signpost  4, 13, SIGNPOST_UP, PhloxLabJournal_18

.ObjectEvents: db 6
	person_event SPRITE_SCIENTIST, 5, 12, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, PhloxLabF3CEO, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 17, 15, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, PhloxLabF3Trainer1, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 16, 10, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, PhloxLabF3Trainer2, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_SCIENTIST, 12, 9, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, PhloxLabF3Trainer3, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_BRUCE, 10, 9, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_PHLOX_LAB_OFFICER_VISIBLE
	person_event SPRITE_PALETTE_PATROLLER, 11, 9, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_PHLOX_LAB_OFFICER_VISIBLE
