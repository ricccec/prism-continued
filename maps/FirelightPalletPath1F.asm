FirelightPalletPath1F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

const_value = 4
	const FIRELIGHT_PALLET_PATH_VARANEOUS
	const FIRELIGHT_PALLET_PATH_NOBU
	const FIRELIGHT_PALLET_PATH_OFFICER
const_value = 8
	const FIRELIGHT_PALLET_PATH_PALETTE_PINK
	const FIRELIGHT_PALLET_PATH_PALETTE_RED
	const FIRELIGHT_PALLET_PATH_PALETTE_BLUE

FirelightPalletPath1FCutscene:
	checkevent EVENT_VARANEOUS_REVIVED
	sif true
		end
	opentext
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_BLUE, RIGHT
	writetext .palette_text_1
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, LEFT
	writetext .palette_text_2
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, LEFT
	writetext .palette_text_3
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, RIGHT
	writetext .palette_text_4
	writetext .palette_text_5
	writetext .palette_text_6
	writetext .palette_text_7
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, LEFT
	writetext .palette_text_8
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, DOWN
	writetext .palette_text_9
	closetext
	applymovement PLAYER, .player_approaches_palette_members
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, DOWN
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_BLUE, DOWN
	opentext
	writetext .before_awaking_varaneous_text
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, UP
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, UP
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_BLUE, UP
	playsound SFX_AEROBLAST
	earthquake 16
	appear FIRELIGHT_PALLET_PATH_VARANEOUS
	cry VARANEOUS
	closetext
	applymovement FIRELIGHT_PALLET_PATH_VARANEOUS, .varaneous_jumps_towards_palette_members
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, UP
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, UP
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_BLUE, UP
	showtext .after_awaking_varaneous_text
	applymovement FIRELIGHT_PALLET_PATH_VARANEOUS, .varaneous_attacks_red
	playsound SFX_KARATE_CHOP
	spriteface FIRELIGHT_PALLET_PATH_VARANEOUS, DOWN
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, LEFT
	pause 16
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, UP
	showtext .varaneous_attacks_red_text
	applymovement FIRELIGHT_PALLET_PATH_VARANEOUS, .varaneous_attacks_pink
	playsound SFX_KARATE_CHOP
	spriteface FIRELIGHT_PALLET_PATH_VARANEOUS, DOWN
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, LEFT
	pause 16
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, UP
	opentext
	writetext .varaneous_attacks_pink_text
	applymovement FIRELIGHT_PALLET_PATH_VARANEOUS, .varaneous_approaches_player
	spriteface PLAYER, RIGHT
	refreshscreen 0
	pokepic VARANEOUS
	cry VARANEOUS
	closepokepic
	opentext
	writetext .varaneous_sniffs_player_text
	cry VARANEOUS
	closetext
	applymovement FIRELIGHT_PALLET_PATH_VARANEOUS, .varaneous_leaves
	spriteface PLAYER, LEFT
	opentext
	writetext .nobu_notices_palettes_text
	spriteface PLAYER, DOWN
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_PINK, DOWN
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_RED, DOWN
	spriteface FIRELIGHT_PALLET_PATH_PALETTE_BLUE, DOWN
	closetext
	appear FIRELIGHT_PALLET_PATH_NOBU
	appear FIRELIGHT_PALLET_PATH_OFFICER
	follow FIRELIGHT_PALLET_PATH_OFFICER, FIRELIGHT_PALLET_PATH_NOBU
	applymovement FIRELIGHT_PALLET_PATH_OFFICER, .officer_and_nobu_approach_player
	spriteface FIRELIGHT_PALLET_PATH_OFFICER, UP
	stopfollow
	showtext .officer_arrests_palettes_text
	applymovement FIRELIGHT_PALLET_PATH_NOBU, .nobu_approaches_player
	opentext
	writetext .nobu_talks_to_player_text
	special Special_BattleTowerFade
	playsound SFX_ENTER_DOOR
	waitsfx
	warp ROUTE_80_NOBU, 5, 4
	special InitRoamVaraneous
	setevent EVENT_VARANEOUS_REVIVED
	clearevent EVENT_FIRELIGHT_POLICE_VISIBLE
	writebyte VARANEOUS
	special SpecialSeenMon
	spriteface PLAYER, LEFT
	end

.palette_text_1
	ctxt "Blue: Red, ancora"
	line "non capisco:"
	cont "perché siamo qui?"

	para "E perché dobbiamo"
	line "continuare a"
	para "indossare questa"
	line "lycra?"
	sdone

.palette_text_2
	ctxt "Red: RIPETO, NON È"
	line "LYCRA!"

	para "È un abito"
	line "tradizionale di"
	cont "Naljo."

	para "Come ti ho già"
	line "detto, Andy,"
	para "abbiamo finito di"
	line "cercare nella"
	para "regione le sfere"
	line "dei Guardiani di"
	cont "Naljo."

	para "Quando Varaneous"
	line "si sveglierà,"
	para "Naljo tornerà a"
	line "essere il paradiso"
	para "che vissero i"
	line "nostri avi!"
	sdone

.palette_text_3
	ctxt "Pink: Perché qui"
	line "ci siamo solo noi"
	cont "tre?"

	para "So che uno degli"
	line "altri è stato"
	para "arrestato, ma gli"
	line "altri due che fine"
	cont "hanno fatto?"
	sdone

.palette_text_4
	ctxt "Red: Anche loro"
	line "sono traditori."

	para "Ci credevano"
	line "criminali in cerca"
	para "di soldi e di"
	line "#mon rari."

	para "Non siamo il Team"
	line "Rocket: vogliamo"
	para "solo che gli"
	line "estranei smettano"
	para "di intromettersi"
	line "nella nostra"
	para "cultura quasi"
	line "dimenticata."
	sdone

.palette_text_5
	ctxt "Pink: Ma<...> loro"
	line "cercavano di"
	para "procurarci soldi"
	line "per coprire più"
	cont "terreno."

	para "In fondo, il fine"
	line "giustif-"
	sdone

.palette_text_6
	ctxt "Red: Zitto!"

	para "Il denaro non mi"
	line "interessa."

	para "Il denaro è parte"
	line "di ciò che ha"
	cont "rovinato Naljo."
	sdone

.palette_text_7
	ctxt "Blue: Eh<...> non so"
	line "se sia una buona"
	cont "idea<...>"

	para "Questo lavoretto"
	line "meglio non"
	para "metterlo nel"
	line "curriculum<...>"
	sdone

.palette_text_8
	ctxt "Red: <...>Se mi"
	line "tradisci anche tu,"
	cont "la pagherai."

	para "Nel mio mondo non"
	line "esistono le"
	para "<``>uscite di"
	line "sicurezza<''><...>"

	para "<...>capito?"

	para "Ricordi cosa ho"
	line "fatto a quel Team"
	para "Rocket che voleva"
	line "rubarmi i"
	cont "#mon?"
	sdone

.palette_text_9
	ctxt "Pink: <...>Ti prego,"
	line "preferirei"
	cont "dimenticarlo."

	para "<...>"

	para "Aspetta, quel"
	line "ragazzino ci ha"
	cont "seguiti fin qui."
	sdone

.player_approaches_palette_members
	step_up
	step_up
	step_right
	turn_head_up
	step_end

.before_awaking_varaneous_text
	ctxt "Red: Perché"
	line "insisti a metterti"
	cont "sulla nostra via?"

	para "Questa creatura e"
	line "i suoi simili sono"
	para "la chiave della"
	line "futura sicurezza"
	cont "di Naljo."

	para "Varaneous da solo"
	line "potrebbe far"
	para "bollire i mari, se"
	line "lo volesse."

	para "Finalmente il"
	line "potere di salvare"
	para "Naljo è a portata"
	line "di mano<...>"

	para "Appena sveglio,"
	line "ancora debole per"
	para "il lungo sonno,"
	line "sarà mio!"

	para "Questa incarnazio-"
	line "ne di fuoco,"
	para "guerra e"
	line "distruzione<...>"

	para "Tutta mia!"
	sdone

.varaneous_jumps_towards_palette_members
	step_down
	jump_step_down
	step_end

.after_awaking_varaneous_text
	ctxt "Red: Varaneous, ti"
	line "sei risvegliato!"

	para "Hai dormito per"
	line "secoli."

	para "Naljo ha un"
	line "disperato bisogno"
	para "di te e degli"
	line "altri tre"
	cont "Guardiani."

	para "La cultura di"
	line "Naljo svanisce, e"
	para "i suoi discendenti"
	line "hanno abbandonato"
	para "la vostra visione:"
	line "accolgono gli"
	para "stranieri a"
	line "braccia aperte."
	sdone

.varaneous_attacks_pink
	fast_slide_step_right
.varaneous_attacks_red
	fast_slide_step_down
	fast_slide_step_up
	step_end

.varaneous_attacks_red_text
	ctxt "Red: Cosa?!"

	para "Perché attacchi"
	line "me<...>?"

	para "Sono un"
	line "discendente!"
	prompt

.varaneous_attacks_pink_text
	ctxt "Pink: La gamba<...>"

	para "È rotta!"
	sdone

.varaneous_approaches_player
	fast_slide_step_right
	jump_step_down
	fast_slide_step_left
	step_end

.varaneous_sniffs_player_text
	ctxt "Varaneous:"
	line "-annusa-"
	sdone

.varaneous_leaves
	fast_slide_step_down
	fast_jump_step_left
	fast_jump_step_left
	fast_jump_step_left
	fast_jump_step_left
	step_end

.nobu_notices_palettes_text
	ctxt "Red: Quel #mon"
	line "ha rubato le altre"
	cont "sfere!"

	para "Nobu: Agente,"
	line "eccoli là!"
	sdone

.officer_and_nobu_approach_player
	step_right
	step_up
	step_right
	step_up
	step_up
	step_up
	step_up
	step_end

.officer_arrests_palettes_text
	ctxt "Agente: Pare che"
	line "alla fine siamo"
	para "riusciti a"
	line "trovarvi."

	para "Vi sbattiamo tutti"
	line "dentro per sempre."

	para "Un momento, dove"
	line "sono Green e"
	cont "Yellow?"

	para "Non importa,"
	line "stiamo facendo"
	cont "progressi<...>"

	para "Ehi, anche tu fai"
	line "parte di questo"
	cont "gruppo?"
	prompt

.nobu_approaches_player
	step_right
	turn_head_up
	step_end

.nobu_talks_to_player_text
	ctxt "Nobu: No, agente."

	para "Il fanatico in"
	line "rosso complottava"
	para "da anni per"
	line "destare i"
	cont "Protettori."

	para "Agente: Quelli"
	line "delle vecchie"
	cont "storie?"

	para "Nobu: Esatto."

	para "Ma aspetta!"

	para "Perché Varaneous"
	line "ha attaccato loro"
	cont "e non te<...>?"

	para "Un momento<...>"

	para "Mi ricordi"
	line "qualcuno che ho"
	cont "visto in TV."

	para "Aspetta!"

	para "Lance è davvero"
	line "tuo padre?"

	para "Il leggendario"
	line "Allenatore di"
	cont "Draghi?"

	para "Ora tutto ha"
	line "senso!"

	para "<...>"

	para "Mi sembri un po'"
	line "in confusione."

	para "Torniamo a casa e"
	line "ti spiegherò"
	cont "tutto."
	prompt

FirelightPalletPath1F_PalettePink:
	trainer EVENT_FIRELIGHT_PALLETPATH_1F_PALETTE_PINK, PATROLLER, 8, .before_battle_text, .battle_won_text, NULL, .script

.script
	opentext
	writetext .after_battle_text
	closetext
	applymovement 2, .movement
	disappear 2
	end

.movement
	step_left
	step_left
	step_left
	step_down
	step_down
	step_left
	step_left
	step_left
	step_end

.before_battle_text
	ctxt "Ehi, tu che ci fai"
	line "qui?"

	para "Non ci"
	line "fermerai!"
	done

.battle_won_text
	ctxt "Che testardaggine."
	done

.after_battle_text
	ctxt "Senti, facciamo"
	line "ciò che va fatto."

	para "Rassegnati, è roba"
	line "più grande di te."

	para "Faremo qualunque"
	line "cosa pur di"
	para "ottenere ciò che"
	line "vogliamo."

	para "Il fine giustifica"
	line "sempre i mezzi."
	sdone

FirelightPalletPath1F_PaletteBlue:
	trainer EVENT_FIRELIGHT_PALLETPATH_1F_PALETTE_BLUE, PATROLLER, 11, .before_battle_text, .battle_won_text, NULL, .script

.script
	opentext
	writetext .after_battle_text
	closetext
	applymovement 3, .movement
	disappear 3
	end

.movement
	rept 5
		step_right
	endr
	step_down
	step_down
	step_down
	step_left
	rept 5
		step_down
	endr
	step_end

.before_battle_text
	ctxt "È il miglior"
	line "lavoro che potessi"
	cont "trovare:"

	para "non lascerò che tu"
	line "me lo porti"
	cont "via!"
	done

.battle_won_text
	ctxt "Niente pietà, eh?"
	done

.after_battle_text
	ctxt "Non so bene cosa"
	line "abbia in mente il"
	para "capo, ma ci ha"
	line "chiamati tutti"
	cont "qui."

	para "Dice che tutto ciò"
	line "che ha fatto"
	para "portava a questo"
	line "momento."

	para "Sono curioso."
	sdone

FirelightPalletPath1F_PaletteRed:
	trainer EVENT_FIRELIGHT_PALLETPATH_1F_PALETTE_RED, PATROLLER, 16, .before_battle_text, .battle_won_text, NULL, .script

.script
	opentext
	writetext .after_battle_text
	closetext
	applymovement 7, .movement
	disappear 7
	end

.movement
	step_up
	step_up
	step_up
	step_left
	step_left
	step_left
	rept 4
		step_up
	endr
	step_end

.before_battle_text
	ctxt "Indovina, idiota."

	para "Arrivi tardi!"

	para "Abbiamo già tutto"
	line "ciò che ci"
	cont "serve<...>!"
	done

.battle_won_text
	ctxt "Non importa."
	done

.after_battle_text
	ctxt "<...>"

	para "Sei proprio come"
	line "tuo padre."

	para "Lui che ha rinne-"
	line "gato le sue radici"
	para "inseguendo la"
	line "fama, da sedicente"
	para "Maestro di"
	line "#mon."

	para "Beh, ora tutto"
	line "questo cambierà."

	para "La tua famiglia ha"
	line "tradito Naljo per"
	cont "l'ultima volta!"

	para "La fiera cultura"
	line "di Naljo si"
	cont "ridesterà!"
	sdone

FirelightPalletPath1F_MapEventHeader:: db 0, 0

.Warps
	db 5
	warp_def $d, $1a, 5, FIRELIGHT_PALLETPATH_1F
	warp_def $1d, $b, 4, FIRELIGHT_PALLETPATH_1F
	warp_def $33, $37, 2, FIRELIGHT_PALLETPATH_B1F
	warp_def $5, $7, 2, FIRELIGHT_PALLETPATH_1F
	warp_def $30, $21, 1, FIRELIGHT_PALLETPATH_1F

.CoordEvents
	db 1
	xy_trigger 0, 17, 47, FirelightPalletPath1FCutscene

.BGEvents
	db 0

.ObjectEvents
	db 9
	person_event SPRITE_PALETTE_PATROLLER, 52, 51, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TRAINER, 3, FirelightPalletPath1F_PalettePink, EVENT_FIRELIGHT_PALLETPATH_1F_PALETTE_PINK
	person_event SPRITE_PALETTE_PATROLLER, 5, 21, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 1, FirelightPalletPath1F_PaletteBlue, EVENT_FIRELIGHT_PALLETPATH_1F_PALETTE_BLUE
	person_event SPRITE_VARANEOUS, 10, 48, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 1, ObjectEvent, EVENT_VARANEOUS_REVIVED
	person_event SPRITE_SAGE, 20, 44, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_FIRELIGHT_POLICE_VISIBLE
	person_event SPRITE_BRUCE, 20, 45, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_NOT | EVENT_FIRELIGHT_POLICE_VISIBLE
	person_event SPRITE_PALETTE_PATROLLER, 29, 48, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 1, FirelightPalletPath1F_PaletteRed, EVENT_FIRELIGHT_PALLETPATH_1F_PALETTE_RED
	person_event SPRITE_PALETTE_PATROLLER, 14, 49, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_VARANEOUS_REVIVED
	person_event SPRITE_PALETTE_PATROLLER, 14, 48, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_VARANEOUS_REVIVED
	person_event SPRITE_PALETTE_PATROLLER, 14, 47, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, ObjectEvent, EVENT_VARANEOUS_REVIVED
