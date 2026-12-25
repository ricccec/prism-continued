MilosF1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MilosF1_RareCandy:
	dw EVENT_MILOS_F1_HIDDENITEM_RARE_CANDY
	db RARE_CANDY

MilosF1_Rival:
	trainer EVENT_MILOS_F1_RIVAL, RIVAL1, RIVAL1_3, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	jumptext .after_battle_text

.before_battle_text
	ctxt "Oh, guarda, il"
	line "marmocchio che non"
	cont "molla mai."

	para "La tua insistenza"
	line "è solo un fastidio"
	para "per tutti gli"
	line "abitanti di Naljo."

	para "Sono stufo di"
	line "questo santarello"
	para "che intralcia di"
	line "nuovo le mie"
	cont "grandi ambizioni."

	para "Spero che ormai i"
	line "tuoi #mon"
	cont "sappiano lottare."
	done

.battle_won_text
	ctxt "Sono troppo tenero"
	line "con questi #mon"
	cont "rammolliti!"
	done

.after_battle_text
	ctxt "Senti, io faccio"
	line "quel che devo, OK?"

	para "Uno come me non"
	line "deve spiegazioni a"
	cont "nessuno."

	para "Solo<...> lasciami"
	line "in pace."
	done

MilosF1Officer:
	faceplayer
	opentext
	writetext .introduction_text
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer OFFICER, 1
	startbattle
	reloadmapafterbattle
	playmapmusic
	opentext
	writetext .after_battle_text
	special Special_BattleTowerFade
	playsound SFX_ENTER_DOOR
	waitsfx
	warpfacing LEFT, PHACELIA_POLICE_F2, 3, 1
	spriteface 2, RIGHT
	opentext
	writetext .mission_text
	callasm .dress_up_as_palette
	closetext
	setevent EVENT_ROUTE_85_POLICEMAN_GONE
	setevent EVENT_IN_UNDERCOVER_MISSION
	blackoutmod PHACELIA_CITY
	callasm CancelMapSign
	jumptext .after_getting_changed_text

.dress_up_as_palette
	ld a, [wPlayerGender]
	ld [wSavedPlayerCharacteristics2], a
	and 1
	add a, $c
	ld [wPlayerGender], a
	ret

.introduction_text
	ctxt "Sto sorvegliando"
	line "questa zona."

	para "Hm<...> Un attimo,"
	line "tu chi sei?"

	para "<...>"

	para "Capisco."

	para "Hai un documento"
	line "d'identità<...>?"

	para "Un visto?"

	para "Un passaporto?"
	sdone

.before_battle_text
	ctxt "Alt! Corrispondi"
	line "all'identikit del"
	para "criminale che"
	line "stiamo cercando."

	para "Un ragazzino coi"
	line "capelli a punta ci"
	para "ha segnalato uno"
	line "straniero che"
	para "vandalizza la zona"
	line "e maltratta i"
	cont "poveri #mon."

	para "<...>"

	para "Aspetta: puoi"
	line "dimostrare di"
	para "trattare i tuoi"
	line "#mon con amore"
	para "e il rispetto che"
	line "meritano?"

	para "Bene, vediamo come"
	line "te la cavi in"
	cont "lotta."
	sdone

.battle_won_text
	ctxt "Devo proprio"
	line "ricredermi!"
	done

.after_battle_text
	ctxt "Beh, hai dato"
	line "prova di te,"
	cont "questo sì."

	para "Però non puoi"
	line "comunque stare"
	cont "qui."

	para "Vieni con me."
	sdone

.mission_text
	ctxt "Se accetti di"
	line "infiltrarti per me"
	para "e scovare un altro"
	line "criminale, ti"
	cont "lascerò restare."

	para "Qui vicino ci sono"
	line "dei Palette"
	para "Patroller, e devi"
	line "aiutarmi ad"
	cont "arrestarne uno."

	para "Tieni: mettiti"
	line "questa divisa,"
	para "guadagna la loro"
	line "fiducia e portane"
	cont "uno da me."
	sdone

.after_getting_changed_text
	ctxt "Ti sta<...>"

	para "Beh<...>"

	para "Interessante."

	para "Attira qui uno di"
	line "quei teppisti."
	done

MilosF1_MapEventHeader:: db 0, 0

.Warps
	db 8
	warp_def $3, $b, 5, ROUTE_77
	warp_def $25, $2f, 2, MILOS_TOWERCLIMB
	warp_def $39, $25, 1, PHACELIA_CITY
	warp_def $1d, $5, 2, MILOS_B2FB
	warp_def $1b, $21, 3, MILOS_B1F
	warp_def $39, $39, 2, PHACELIA_GYM
	warp_def $11, $1b, 2, MILOS_B2F
	warp_def $15, $15, 1, MILOS_B1F

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 28, 25, SIGNPOST_ITEM, MilosF1_RareCandy

.ObjectEvents
	db 7
	person_event SPRITE_SILVER, 8, 11, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, PERSONTYPE_TRAINER, 4, MilosF1_Rival, EVENT_MILOS_F1_RIVAL
	person_event SPRITE_POKE_BALL, 42, 12, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, TRADE_STONE, EVENT_MILOS_F1_ITEM_TRADE_STONE
	person_event SPRITE_POKE_BALL, 56, 54, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, CALCIUM, EVENT_MILOS_F1_ITEM_CALCIUM
	person_event SPRITE_POKE_BALL, 5, 37, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, NUGGET, EVENT_MILOS_F1_ITEM_NUGGET
	person_event SPRITE_POKE_BALL, 24, 19, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, ESCAPE_ROPE, EVENT_MILOS_F1_ITEM_ESCAPE_ROPE
	person_event SPRITE_BOULDER, 48, 17, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_OFFICER, 57, 37, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, MilosF1Officer, EVENT_ARRESTED_PALETTE_BLACK
