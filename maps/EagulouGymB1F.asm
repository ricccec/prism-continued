EagulouGymB1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_TILES, .prison_doors

.prison_doors
	copy wCageKeyDoorsArrayBank
	dba EagulouGymB1FChangeBlockArray
	db (EagulouGymB1FChangeBlockArrayEnd - EagulouGymB1FChangeBlockArray) / 5
	endcopy
	farjump UpdateCageKeyDoorsScript

EagulouGymB1FChangeBlockArray:
	eventflagchangeblock EVENT_EAGULOU_DOOR_1, 4, 4, $57
EagulouGymB1FChangeBlockArrayEntrySizeEnd:
	eventflagchangeblock EVENT_EAGULOU_DOOR_2, 16, 4, $57
	eventflagchangeblock EVENT_EAGULOU_DOOR_3, 4, 14, $57
	eventflagchangeblock EVENT_EAGULOU_DOOR_4, 16, 14, $57
EagulouGymB1FChangeBlockArrayEnd:

EagulouGymB1FGuide:
	ctxt "Questa è in"
	line "pratica"
	para "un'estensione"
	line "dell'Isola"
	cont "Saxifrage."

	para "Era così piena che"
	line "hanno dovuto"
	para "trasferire alcuni"
	line "detenuti in questa"
	cont "prigione."
	done

EagulouGymB1FDoor1:
	dw EVENT_EAGULOU_DOOR_1
	writebyte 0
	jump EagulouGymB1FDoor

EagulouGymB1FDoor2:
	dw EVENT_EAGULOU_DOOR_2
	writebyte 1
	jump EagulouGymB1FDoor

EagulouGymB1FDoor4:
	dw EVENT_EAGULOU_DOOR_4
	writebyte 3
	; fallthrough
EagulouGymB1FDoor:
	pushvar
	loadarray .EagulouGymB1FTrainerEventsArray
	readarrayhalfword 0
	checkevent -1
	sif false
		jumptext .keys_wont_work_text
	popvar
	jumpstd cagekeydoor

.EagulouGymB1FTrainerEventsArray:
	dw EVENT_EAGULOU_GYM_B1F_TRAINER_1
.EagulouGymB1FTrainerEventsArrayEntrySizeEnd:
	dw EVENT_EAGULOU_GYM_B1F_TRAINER_3
	dw 0
	dw EVENT_EAGULOU_GYM_B1F_TRAINER_2

.keys_wont_work_text:
	ctxt "Nessuna delle tue"
	line "chiavi apre"
	cont "questa porta."
	done

EagulouGymB1F_Trainer_1:
	trainer EVENT_EAGULOU_GYM_B1F_TRAINER_1, GRUNTM, 1, .before_battle_text, .battle_won_text, NULL, .script

.script
	opentext
	checkevent EVENT_EAGULOU_JAIL_GOT_NPC_KEY_1
	sif true
		jumptext .after_key_text
	writetext .give_key_text
	verbosegiveitem CAGE_KEY, 1
	sif false, then
		waitbutton
		jumptext EagulouGymB1F_Text_NoSpace
	sendif
	setevent EVENT_EAGULOU_JAIL_GOT_NPC_KEY_1
	closetextend

.before_battle_text
	ctxt "Lo spirito del"
	line "Team Rocket"
	cont "vivrà per sempre!"
	done

.battle_won_text
	ctxt "Ahi, va bene: mi"
	line "prendo una pausa."
	done

.give_key_text
	ctxt "Se vuoi dare"
	line "fastidio a quella"
	para "patetica Palette"
	line "Patroller, prendi"
	cont "questa chiave."
	sdone

.after_key_text
	ctxt "Sarò sempre fedele"
	line "a Giovanni."

	para "Un giorno tornerà"
	line "e riunirà il"
	cont "Team Rocket!"
	done

EagulouGymB1F_Trainer_2:
	trainer EVENT_EAGULOU_GYM_B1F_TRAINER_2, SAILOR, 3, .before_battle_text, .battle_won_text, NULL, .script

.script
	opentext
	checkevent EVENT_EAGULOU_JAIL_GOT_NPC_KEY_2
	sif true
		jumptext .after_key_text
	writetext .give_key_text
	verbosegiveitem CAGE_KEY, 1
	sif false, then
		waitbutton
		jumptext EagulouGymB1F_Text_NoSpace
	sendif
	setevent EVENT_EAGULOU_JAIL_GOT_NPC_KEY_2
	closetextend

.before_battle_text
	ctxt "Che male c'è a"
	line "provare a rubare"
	para "una nave piena di"
	line "#mon rari?"
	done

.battle_won_text
	ctxt "Mi sa che devo"
	line "scontare la pena."
	done

.give_key_text
	ctxt "Beh, ecco la"
	line "chiave della cella"
	cont "del Rocket."
	sdone

.after_key_text
	ctxt "Se provo a"
	line "scappare mi danno"
	cont "l'ergastolo!"
	done

EagulouGymB1F_Trainer_3:
	trainer EVENT_EAGULOU_GYM_B1F_TRAINER_3, PATROLLER, 20, .before_battle_text, .battle_won_text, NULL, .script
.script
	opentext
	checkevent EVENT_EAGULOU_JAIL_GOT_NPC_KEY_3
	sif true
		jumptext .after_key_text
	writetext .give_key_text
	verbosegiveitem CAGE_KEY, 1
	sif false, then
		waitbutton
		jumptext EagulouGymB1F_Text_NoSpace
	sendif
	setevent EVENT_EAGULOU_JAIL_GOT_NPC_KEY_3
	closetextend

.before_battle_text
	ctxt "Questa prigione fa"
	line "proprio schifo!"

	para "Trovato: farò lo"
	line "sciopero della"
	para "fame e mi"
	line "lasceranno andare!"
	done

.battle_won_text
	ctxt "Ma dai! Il mio"
	line "ragazzo non sarà"
	para "contento quando lo"
	line "saprà!"
	done

.give_key_text
	ctxt "Vai a scocciare il"
	line "direttore, mi hai"
	cont "stancato."
	sdone

.after_key_text
	ctxt "Mi fai entrare di"
	line "nascosto dei"
	cont "pasticcini?"
	done

EagulouGymB1FLeader:
	faceplayer
	opentext
	checkflag ENGINE_STARBADGE
	sif true
		jumptext .already_battled_text
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer SILVER, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	setflag ENGINE_STARBADGE
	playmusic MUSIC_JOHTO_GYM
	writetext .after_badge_text
	givetm TM_FLASH + RECEIVED_TM
	jumptext .after_TM_text

.already_battled_text
	ctxt "Non dimenticare"
	line "mai il legame"
	para "speciale coi tuoi"
	line "#mon."
	done

.before_battle_text
	ctxt "<...>Mi chiamo"
	line "Silver."

	para "Sono il direttore"
	line "e Capopalestra di"
	cont "Eagulou."

	para "Un tempo credevo"
	line "che contassero"
	para "solo i #mon"
	line "forti!"

	para "Un #mon può"
	line "sembrare debole,"
	para "ma il legame tra"
	line "un Allenatore e"
	para "un #mon ha un"
	line "potenziale"
	cont "illimitato!"

	para "Abbi pazienza e i"
	line "tuoi #mon"
	para "diventeranno i"
	line "tuoi più grandi"
	cont "alleati!"

	para "<PLAYER>!"

	para "Ti sfido!"
	sdone

.battle_won_text
	ctxt "<...>Notevole."

	para "Hai un legame"
	line "forte con la tua"
	cont "squadra!"
	done

.received_badge_text
	ctxt "<PLAYER> ottiene"
	line "la Medaglia"
	cont "Stella!"
	done

.after_badge_text
	ctxt "<...>Penso che te"
	line "la meriti."

	para "L'ho ricevuta anni"
	line "fa dal saggio"
	para "Anziano della"
	line "Torre Sprout."

	para "Ho capito il suo"
	line "consiglio solo"
	cont "anni dopo:"
	para "i #mon non"
	line "sono armi."
	sdone

.after_TM_text
	ctxt "<...>Questa MT si"
	line "chiama Flash."

	para "Non è una MT molto"
	line "amata, ma illumina"
	para "i luoghi bui e in"
	line "lotta riduce la"
	para "precisione del"
	line "nemico."
	done

EagulouGymB1F_Text_NoSpace:
	ctxt "Libera un po' di"
	line "spazio, ti va?!"
	done

EagulouGymB1F_MapEventHeader:: db 0, 0

.Warps
	db 1
	warp_def $10, $11, 2, EAGULOU_GYM_F1

.CoordEvents
	db 0

.BGEvents
	db 4
	signpost 4, 4, signpost_reset SIGNPOST_READ, EagulouGymB1FDoor1
	signpost 4, 16, signpost_reset SIGNPOST_READ, EagulouGymB1FDoor2
	signpost 14, 4, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 2
	signpost 14, 16, signpost_reset SIGNPOST_READ, EagulouGymB1FDoor4

.ObjectEvents
	db 6
	person_event SPRITE_ROCKET, 12, 15, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 0, EagulouGymB1F_Trainer_1, -1
	person_event SPRITE_SILVER, 2, 15, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, EagulouGymB1FLeader, -1
	person_event SPRITE_SAILOR, 12, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 0, EagulouGymB1F_Trainer_2, -1
	person_event SPRITE_PALETTE_PATROLLER, 2, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, 8 + PAL_OW_PURPLE, PERSONTYPE_TRAINER, 0, EagulouGymB1F_Trainer_3, -1
	person_event SPRITE_OFFICER, 8, 10, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TEXTFP, 0, EagulouGymB1FGuide, -1
	person_event SPRITE_POKE_BALL, 6, 8, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_KEY, EVENT_EAGULOU_GYM_B1F_ITEM_CAGE_KEY
