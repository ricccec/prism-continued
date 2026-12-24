SilphCo_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SilphCoWorker:
	ctxt "Oziare è male."
	line "Io amo lavorare!"
	done

SilphCoSecurityOfficer:
	ctxt "Spiacente, non"
	line "puoi salire qui."
	done

SilphCoBasementGuard:
	ctxt "Non puoi scendere"
	line "qui sotto."
	done

SilphCoReceptionist:
	checkevent EVENT_MET_BLUE
	sif true
		jumptext .generic_welcome_text
	setevent EVENT_MET_BLUE
	showtext .first_welcome_text
	spriteface PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 32
	appear 6
	applymovement 6, .blue_appears
	spriteface 6, LEFT
	showtext .blue_introduction_text
	disappear 7
	follow 6, PLAYER
	applymovement 6, .blue_chases_after_employee
	stopfollow
	warpfacing UP, SILPH_CO, 7, 39
	clearevent EVENT_BLUE_ON_FIRST_FLOOR
	showtext .master_ball_project_explanation_text
	showemote EMOTE_QUESTION, 4, 32
	spriteface PLAYER, LEFT
	spriteface 4, RIGHT
	jumptext .after_employee_runs_away_text

.blue_appears
	step_left
	step_left
	step_left
	step_down
	step_left
	step_left
	step_end

.blue_chases_after_employee
	step_right
	step_right
	step_right
	step_up
	rept 7
		step_right
	endr
	step_up
	step_up
	step_up
	step_end

.generic_welcome_text
	ctxt "Benvenuti alla"
	line "Silph SpA."
	done

.first_welcome_text
	ctxt "Benvenuti alla"
	line "Silph SpA."

	para "Temo che non"
	line "facciamo visite"
	para "guidate, quindi"
	line "devo chiederti"
	cont "di<...>"

	para "???: Aspetta, non"
	line "andartene ancora!"
	sdone

.blue_introduction_text
	ctxt "Permettimi di"
	line "presentarmi<...>"

	para "Mi chiamo sig."
	line "Oak."

	para "Ho già sentito"
	line "parlare di te<...>"

	para "Lance è tuo"
	line "padre, vero?"

	para "Dopo averlo"
	line "sfidato, diventai"
	para "Campione per poco"
	line "tempo, finché Red"
	para "non si mise in"
	line "mezzo."

	para "Lotto ancora ogni"
	line "tanto, ma ora mi"
	para "interessa di più"
	line "sviluppare"
	para "progetti che"
	line "rispettino"
	cont "l'ambiente."

	para "Ho studiato a"
	line "Kalos e, al mio"
	para "ritorno, mi hanno"
	line "offerto questo"
	cont "incarico."

	para "Il nonno aveva"
	line "conoscenze belle"
	cont "solide!"

	para "Vieni, ti mostro"
	line "il mio ultimo"
	cont "progetto."
	sdone

.master_ball_project_explanation_text
	ctxt "Abbiamo provato"
	line "diversi prototipi"
	para "per sviluppare la"
	line "#ball"
	cont "perfetta."

	para "Quando ho preso"
	line "il comando, ho"
	para "reso l'azienda"
	line "ecosostenibile."

	para "Ciò ha ritardato"
	line "la versione per"
	para "il mercato della"
	line "Master Ball."

	para "Ma credo che ora"
	line "ci siamo!"

	para "Abbiamo finito la"
	line "prima versione"
	para "commerciale di"
	line "questa Ball, e<...>"
	sdone

.after_employee_runs_away_text
	ctxt "Aspetta<...> qui c'è"
	line "qualcosa che non"
	cont "va."

	para "Manca un chip<...>"

	para "<PLAYER>, giusto?"

	para "Mi spiace, ma<...>"

	para "Ecco, il"
	line "responsabile del"

	para "progetto è un mio"
	line "buon amico."

	para "Vive a Primisola,"
	line "a sud del Monte"
	cont "Brace."

	para "Puoi darci una"
	line "mano, per favore?"

	para "Se lo trovi, farò"
	line "in modo che ne"
	cont "valga la pena."
	done

SilphCoBlue:
	faceplayer
	opentext
	checkevent EVENT_WON_AGAINST_BLUE
	sif true
		jumptext .already_battled_text
	checkevent EVENT_MET_CELIO
	sif false
		jumptext .please_find_guy_text
	writetext .want_to_battle_text
	yesorno
	sif false
		closetextend
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer BLUE, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	setevent EVENT_WON_AGAINST_BLUE
	jumptext .after_battle_text

.already_battled_text
	ctxt "Grazie ancora per"
	line "quella gran"
	cont "lotta!"

	para "Devo affinare le"
	line "mie capacità."

	para "Ho sempre voluto"
	line "visitare l'Albero"
	para "della Lotta di"
	line "Alola."

	para "Lì potrei fare"
	line "pratica contro"
	para "Allenatori di"
	line "ogni tipo!"
	done

.want_to_battle_text
	ctxt "Oh, ehi, ti va"
	line "una lotta?"
	done

.please_find_guy_text
	ctxt "Trova il mio"
	line "amico, ti prego."

	para "Questo progetto"
	line "va completato!"
	done

.before_battle_text
	ctxt "Diamoci dentro!"
	sdone

.battle_won_text
	ctxt "Wow, sei davvero"
	line "fuori dal comune!"
	done

.after_battle_text
	ctxt "Sei davvero forte"
	line "e tratti i tuoi"
	para "#mon in modo"
	line "molto nobile."

	para "Se vuoi, ti do"
	line "accesso al"
	cont "seminterrato."

	para "È lì che"
	line "coltiviamo le"
	para "Ghicocche per le"
	line "Master Ball."

	para "Solo i più abili"
	line "fabbricanti di"
	para "Ball hanno una"
	line "chance di creare"
	cont "Master Ball."

	para "L'albero da"
	line "frutto è quasi"
	para "estinto, quindi"
	line "deve maneggiarlo"
	para "solo gente"
	line "fidata."
	done

SilphCo_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 7
	warp_def $7, $2, 8, SAFFRON_CITY
	warp_def $7, $3, 8, SAFFRON_CITY
	warp_def $0, $e, 4, SILPH_CO
	warp_def $e, $d, 3, SILPH_CO
	warp_def $e, $b, 6, SILPH_CO
	warp_def $20, $b, 5, SILPH_CO
	warp_def $6, $f, 1, SILPH_CO_B1F

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 6
	person_event SPRITE_OFFICER, 6, 15, $2, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SilphCoBasementGuard, EVENT_WON_AGAINST_BLUE
	person_event SPRITE_OFFICER, 32, 13, $3, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_TEXTFP, 0, SilphCoSecurityOfficer, -1
	person_event SPRITE_BLUE, 39, 6, $7, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SilphCoBlue, -1
	person_event SPRITE_RECEPTIONIST, 2, 3, $6, 0, 0, -1, -1, 8 + PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, SilphCoReceptionist, -1
	person_event SPRITE_BLUE, 3, 9, $6, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_BLUE_ON_FIRST_FLOOR
	person_event SPRITE_OFFICER,  1, 14, $2, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, SilphCoSecurityOfficer, EVENT_MET_BLUE
	