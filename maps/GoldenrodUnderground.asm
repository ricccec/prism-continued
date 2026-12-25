GoldenrodUnderground_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

GoldenrodUnderground_NoEntrySign:
	ctxt "VIETATO ANDARE"
	line "OLTRE QUESTO"
	cont "PUNTO"
	done

GoldenrodUnderground_Trainer_1:
	trainer EVENT_GOLDENROD_UNDERGROUND_TRAINER_1, SUPER_NERD, 6, .before_battle_text, .defeated_text

	ctxt "Vuoi completare il"
	line "Dex di Naljo?"

	para "Wow, che obiettivo"
	line "ambizioso!"
	done

.before_battle_text
	ctxt "Voglio vedere i"
	line "tuoi #mon rari!"
	done

.defeated_text
	ctxt "Non c'è motivo di"
	line "arrabbiarsi!"
	done

GoldenrodUnderground_Trainer_2:
	trainer EVENT_GOLDENROD_UNDERGROUND_TRAINER_2, OFFICER, 2, .before_battle_text, .defeated_text

	ctxt "Lotte civili, mi"
	line "raccomando, o"
	para "sigillo questo"
	line "posto."

	para "Lo vuoi sulla"
	line "coscienza?"
	done

.before_battle_text
	ctxt "Non ti ho mai"
	line "visto da queste"
	cont "parti."

	para "Spero che tu non"
	line "stia creando"
	cont "problemi."
	done

.defeated_text
	ctxt "Ah, beh."
	done

GoldenrodUnderground_Trainer_3:
	trainer EVENT_GOLDENROD_UNDERGROUND_TRAINER_3, SUPER_NERD, 7, .before_battle_text, .defeated_text

	ctxt "Alla Sala Giochi"
	line "puoi provare"
	para "cinque giochi"
	line "diversi!"
	done

.before_battle_text
	ctxt "Hai già visto la"
	line "nuova Sala"
	cont "Giochi?"
	done

.defeated_text
	ctxt "Ho solo fatto una"
	line "domanda!"
	done

GoldenrodUnderground_Trainer_4:
	trainer EVENT_GOLDENROD_UNDERGROUND_TRAINER_4, POKEMANIAC, 4, .before_battle_text, .battle_won_text

	ctxt "Stai facendo il"
	line "#dex? Ecco un"
	cont "consiglio d'oro."

	para "Visita altre"
	line "regioni con il"
	cont "Magnetotreno."

	para "Pare che Naljo"
	line "sia piena di"
	cont "#mon rari!"
	done

.before_battle_text
	ctxt "Secondo me hai"
	line "dei #mon rari"
	cont "con te."

	para "Fammeli vedere!"
	done

.battle_won_text
	ctxt "Gaah! Ho perso!"
	line "Che rabbia!"
	done

GoldenrodUnderground_Trainer_5:
	trainer EVENT_GOLDENROD_UNDERGROUND_TRAINER_5, BURGLAR, 4, .before_battle_text, .battle_won_text

	ctxt "Questo posto"
	line "abbandonato è il"
	para "mio covo da una"
	line "vita."

	para "E ora arrivano"
	line "ragazzini a"
	cont "picchiarmi?"

	para "Non c'è più"
	line "privacy?"
	done

.before_battle_text
	ctxt "!"

	para "Chi<...>!?"
	done

.battle_won_text
	ctxt "Pietà!"
	line "Come vuoi tu!"
	done

GoldenrodUnderground_YoungerHaircutBrother:
	opentext
	checkcode VAR_WEEKDAY
	isinsingulararray .workdays_array
	sif false
		jumptext GoldenrodUnderground_HaircutBrothers_NotTodayText
	checkflag ENGINE_GOLDENROD_UNDERGROUND_GOT_HAIRCUT
	sif true
		jumptext .already_cut_hair_text
	special PlaceMoneyTopRight
	writetext .welcome_text
	yesorno
	sif false
		jumptext .declined_text
	checkmoney 0, 300
	sif =, 2
		jumptext .not_enough_money_text
	writetext .select_mon_text
	buttonsound
	special Special_YoungerHaircutBrother
	sif <, 2
		jumptext .declined_text
	setflag ENGINE_GOLDENROD_UNDERGROUND_GOT_HAIRCUT
	takemoney 0, 300
	special PlaceMoneyTopRight
	writetext .go_text
	closetext
	special Special_BattleTowerFade
	playwaitsfx SFX_HEAL_POKEMON
	special FadeInPalettes
	opentext
	writetext .done_text
	jump GoldenrodUnderground_HaircutBrothers_Finish

.workdays_array
	db SUNDAY, WEDNESDAY, FRIDAY, -1

.welcome_text
	ctxt "Benvenuti al"
	line "Salone #mon!"

	para "Sono il più"
	line "giovane e meno"
	cont "caro dei fratelli"
	cont "parrucchieri."

	para "Sistemo il tuo"
	line "#mon per soli"
	cont "¥300."

	para "Allora? Che dici?"
	done

.not_enough_money_text
	ctxt "Mi spiace, ti"
	line "servono più soldi."
	done

.select_mon_text
	ctxt "OK, quale #mon"
	line "devo sistemare?"
	done

.already_cut_hair_text
	ctxt "Il mio turno è"
	line "finito per oggi."
	done

.declined_text
	ctxt "No?"
	line "Che tristezza."
	done

.go_text
	ctxt "OK! Lo renderò"
	line "uno schianto!"
	sdone

.done_text
	ctxt "Ecco qua!"
	line "Fatto!"
	sdone

GoldenrodUnderground_OlderHaircutBrother:
	opentext
	checkcode VAR_WEEKDAY
	isinsingulararray GoldenrodUnderground_OlderHaircutBrother_Workdays
	sif false
		jumptext GoldenrodUnderground_HaircutBrothers_NotTodayText
	checkflag ENGINE_GOLDENROD_UNDERGROUND_GOT_HAIRCUT
	sif true
		jumptext GoldenrodUnderground_OlderHaircutBrother_ShiftOverText
	special PlaceMoneyTopRight
	writetext GoldenrodUnderground_OlderHaircutBrother_WelcomeText
	yesorno
	sif false
		jumptext GoldenrodUnderground_OlderHaircutBrother_DeclinedText
	checkmoney 0, 500
	sif =, 2
		jumptext GoldenrodUnderground_OlderHaircutBrother_NeedMoreMoneyText
	writetext GoldenrodUnderground_OlderHaircutBrother_WhichMonText
	buttonsound
	special Special_YoungerHaircutBrother
	sif <, 2
		jumptext GoldenrodUnderground_OlderHaircutBrother_DeclinedText
	setflag ENGINE_GOLDENROD_UNDERGROUND_GOT_HAIRCUT
	takemoney 0, 500
	special PlaceMoneyTopRight
	writetext GoldenrodUnderground_OlderHaircutBrother_LetsGoText
	closetext
	special Special_BattleTowerFade
	playwaitsfx SFX_HEAL_POKEMON
	special FadeInPalettes
	opentext
	writetext GoldenrodUnderground_OlderHaircutBrother_DoneText
GoldenrodUnderground_HaircutBrothers_Finish:
	sif =, 2
		writetext .little_happier
	selse
		sif =, 3
			writetext .happy
		selse
			writetext .delighted
		sendif
	sendif
	special PlayCurMonCry
	endtext

.little_happier
	text_from_ram wStringBuffer1
	ctxt " sembra"
	line "un po' più"
	cont "felice."
	done

.happy
	text_from_ram wStringBuffer1
	ctxt " sembra"
	line "felice."
	done

.delighted
	text_from_ram wStringBuffer1
	ctxt " sembra"
	line "raggiante!"
	done

GoldenrodUnderground_OlderHaircutBrother_Workdays:
	db TUESDAY, THURSDAY, SATURDAY, -1

GoldenrodUnderground_OlderHaircutBrother_WelcomeText:
	ctxt "Benvenuti!"

	para "Gestisco il"
	line "Salone #mon!"

	para "Sono il maggiore"
	line "e più bravo dei"
	cont "fratelli"
	cont "parrucchieri."

	para "Faccio bello il"
	line "tuo #mon per"
	cont "soli ¥500."

	para "Vuoi che me ne"
	line "occupi?"
	done

GoldenrodUnderground_OlderHaircutBrother_NeedMoreMoneyText:
	ctxt "Ti servono più"
	line "soldi di così."
	done

GoldenrodUnderground_OlderHaircutBrother_WhichMonText:
	ctxt "Di quale #mon"
	line "devo occuparmi?"
	done

GoldenrodUnderground_OlderHaircutBrother_ShiftOverText:
	ctxt "Faccio solo un"
	line "taglio al giorno."

	para "Per oggi ho"
	line "chiuso."
	done

GoldenrodUnderground_OlderHaircutBrother_DeclinedText:
	ctxt "Ah sì?"
	line "Che peccato!"
	done

GoldenrodUnderground_OlderHaircutBrother_LetsGoText:
	ctxt "OK! Guarda come"
	line "diventa bello!"
	sdone

GoldenrodUnderground_OlderHaircutBrother_DoneText:
	ctxt "Ecco! Finito!"
	sdone

GoldenrodUnderground_HaircutBrothers_NotTodayText:
	ctxt "Oggi non lavoro."
	done

GoldenrodUnderground_MapEventHeader:: db 0, 0

.Warps
	db 6
	warp_def $2, $1, 3, GOLDENROD_UNDERGROUND_ENTRY_A
	warp_def $22, $1, 3, GOLDENROD_UNDERGROUND_ENTRY_B
	warp_def $6, $12, 4, GOLDENROD_UNDERGROUND
	warp_def $23, $f, 3, GOLDENROD_UNDERGROUND
	warp_def $23, $10, 3, GOLDENROD_UNDERGROUND
	warp_def $1f, $10, 1, GOLDENROD_SWITCHES

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 6, 19, SIGNPOST_TEXT, GoldenrodUnderground_NoEntrySign

.ObjectEvents
	db 7
	person_event SPRITE_SUPER_NERD, 15, 5, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, GoldenrodUnderground_YoungerHaircutBrother, -1
	person_event SPRITE_SUPER_NERD, 11, 5, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, GoldenrodUnderground_OlderHaircutBrother, -1
	person_event SPRITE_SUPER_NERD, 29,  3, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 4, GoldenrodUnderground_Trainer_1, -1
	person_event SPRITE_OFFICER, 23,  1, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, GoldenrodUnderground_Trainer_2, -1
	person_event SPRITE_SUPER_NERD,  9,  0, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 3, GoldenrodUnderground_Trainer_3, -1
	person_event SPRITE_POKEMANIAC, 18,  0, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, GoldenrodUnderground_Trainer_4, -1
	person_event SPRITE_BURGLAR, 33, 15, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, GoldenrodUnderground_Trainer_5, -1
