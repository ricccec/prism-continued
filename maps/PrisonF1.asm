PrisonF1_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_TILES, PrisonF1_UpdateLockedDoors

PrisonF1_UpdateLockedDoors:
	copy wCageKeyDoorsArrayBank
	dba PrisonF1ChangeBlockArray
	db (PrisonF1ChangeBlockArrayEnd - PrisonF1ChangeBlockArray) / 5
	endcopy
	farjump UpdateCageKeyDoorsScript

PrisonF1ChangeBlockArray:
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_1, 20, 6, $1a
PrisonF1ChangeBlockArrayEntrySizeEnd:
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_2, 34, 4, $1a
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_3, 36, 18, $57
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_4, 34, 26, $18
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_5, 26, 26, $18
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_6, 18, 26, $18
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_7, 12, 22, $18
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_8, 4, 22, $18
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_9, 4, 30, $57
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_10, 10, 30, $57
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_11, 36, 30, $57
	eventflagchangeblock EVENT_PRISON_LOCKED_DOOR_12, 22, 30, $57
PrisonF1ChangeBlockArrayEnd:

PrisonF1CellSignpost:
	ctxt "Niente salti per"
	line "tentare la fuga."

	para "Non dimenticare:"
	line "resterai qui"
	cont "per sempre."
	done

PrisonF1BlackPatroller:
	faceplayer
	opentext
	checkevent EVENT_PRISON_ROOF_CARD
	sif true
		jumptext .after_card_explanation_text
	writetext .intro_text
	verbosegiveitem ROOF_CARD, 1
	waitbutton
	writetext .after_give_card_text
	setevent EVENT_PRISON_ROOF_CARD
	endtext

.intro_text
	ctxt "Io ti riconosco."

	para "Per colpa della"
	line "tua infiltrazione"
	cont "sono finito qui."

	para "Potrei dare a te"
	line "la colpa, ma ho"
	cont "passato molto"
	para "tempo qui dentro"
	line "a riflettere sulle"
	para "scelte della mia"
	line "vita."

	para "Non solo le mie:"
	line "il tipo di scelte"
	para "che spinge ognuno"
	line "di noi a cambiare"
	para "la strada che ha"
	line "imboccato."

	para "Io mi sono unito a"
	line "un gruppo di Alle-"
	para "natori estremi nei"
	line "mezzi per imporre"
	para "la propria"
	line "filosofia."

	para "Usavamo di tutto,"
	line "perfino l'oppres-"
	para "sione psichica coi"
	line "nostri #mon per"
	cont "averla vinta."

	para "Credevo di fare"
	line "del bene<...>"

	para "<...>di rendere un"
	line "servizio alle"
	para "generazioni future"
	line "migliorando radi-"
	para "calmente la cre-"
	line "scita dei #mon."

	para "Ci ho creduto fino"
	line "ai primi scontri"
	para "con te: tu, umile"
	line "Allenatore che,"
	para "con una squadra di"
	line "#mon qualunque,"
	para "hai battuto i no-"
	line "stri geneticamente"
	cont "superiori."

	para "Hai mostrato vero"
	line "rispetto per la"
	para "tua squadra e"
	line "creato un legame"
	para "estremamente"
	line "positivo con loro."

	para "Al mondo servono"
	line "più Allenatori"
	cont "come te, non noi."

	para "Tieni, prendi."

	para "Lo meriti più"
	line "di me."
	sdone

.after_give_card_text
	ctxt "È una carta che ho"
	line "trovato per terra."

	para "Con questa si"
	line "accede al tetto."

	para "La porta del sot-"
	line "terraneo è chiusa"
	cont "da un codice."

	para "È lì che tengono"
	line "i #mon ribelli"
	cont "della prigione."

	para "Qualcun altro sa-"
	line "prà la password."
	done

.after_card_explanation_text
	ctxt "Pensa ai fatti"
	line "tuoi."
	done

PrisonF1_Trainer_1:
	trainer EVENT_PRISON_F1_TRAINER_1, COOLTRAINERM, 10, .before_battle_text, .battle_won_text

	ctxt "Sembri una giovane"
	line "persona sensata,"
	para "con uno stile di"
	line "vita molto"
	cont "sensato."

	para "Insegui la vita"
	line "che vuoi, non"
	para "quella che gli al-"
	line "tri si aspettano,"
	para "e grazie a questa"
	line "scelta accadranno"
	para "grandi cose a te e"
	line "a chi ti è stato"
	cont "vicino."

	para "Se vuoi un'infor-"
	line "mazione affidabi-"
	para "le: prova a salire"
	line "sul tetto."

	para "Molte guardie"
	line "salgono lì a bere"
	para "e fumare durante"
	line "le pause."

	para "Qualcuna sarà così"
	line "ubriaca da farsi"
	para "scappare la pass-"
	line "word segreta."
	done

.before_battle_text
	ctxt "La prigione non è"
	line "poi così male."

	para "Almeno non pago le"
	line "rate del prestito"
	cont "universitario."
	done

.battle_won_text
	ctxt "Più interessi,"
	line "più dolori."
	done

PrisonF1_Trainer_2:
	trainer EVENT_PRISON_F1_TRAINER_2, FISHER, 14, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	faceplayer
	showtext .after_battle_text
	check_just_battled
	sif false
		end
	readpersonxy 5, wScriptBuffer
	writebyte 35 + 4
	comparevartobyte wScriptBuffer
	sif !=, 2
		end
	writebyte 26 + 4
	comparevartobyte wScriptBuffer + 1
	sif !=, 2
		end
	checkcode VAR_FACING
	sif =, RIGHT, then
		applymovement 4, PrisonF1_BlockableTrainerMovesRight
	selse
		applymovement 4, PrisonF1_BlockableTrainerMovesLeft
	sendif
	end

.before_battle_text
	ctxt "<...>Spero che la mia"
	line "Jasmine mi stia"
	para "ancora aspettando"
	line "là fuori."
	done

.battle_won_text
	ctxt "Non vale! Ero"
	line "distratto!"
	done

.after_battle_text
	ctxt "Mi spiace, ma non"
	line "ho informazioni"
	para "da condividere"
	line "con te."
	sdone

PrisonF1_Trainer_3:
	trainer EVENT_PRISON_F1_TRAINER_3, BIKER, 9, .before_battle_text, .battle_won_text, NULL, .Script

.before_battle_text
	ctxt "Adesso fanno"
	line "entrare anche i"
	cont "ragazzini qui?"

	para "Da oggi la prigio-"
	line "ne non è più cool."
	done

.battle_won_text
	ctxt "Non ci posso"
	line "credere!"

	para "La prigione è di-"
	line "ventata un posto"
	para "dove gli hipster"
	line "alla moda finisco-"
	para "no per <``>disobbe-"
	line "dienza civile<''>"
	cont "non violenta."
	done

.give_key_text
	ctxt "Mi sono fatto rin-"
	line "chiudere qui solo"
	para "per guadagnarmi un"
	line "po' di rispetto."

	para "<...>Ecco perché que-"
	line "sta chiave non mi"
	cont "serve più."
	sdone

.after_key_text
	ctxt "Mi sono fatto rin-"
	line "chiudere qui solo"
	para "per guadagnarmi il"
	line "rispetto dei miei"
	cont "simili."
	done

.Script
	opentext
	checkevent EVENT_PRISON_GOT_KEY_FROM_TRAINER_3
	sif true
		jumptextfaceplayer .after_key_text
	writetext .give_key_text
	writehalfword EVENT_PRISON_GOT_KEY_FROM_TRAINER_3
PrisonF1_TrainerGiveKey:
	verbosegiveitem CAGE_KEY, 1
	waitbutton
	sif false
		jumptext .no_room_text
	setevent -1
	closetextend

.no_room_text
	ctxt "Libera spazio."
	done

PrisonF1_Trainer_4:
	trainer EVENT_PRISON_F1_TRAINER_4, SAILOR, 4, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	opentext
	checkevent EVENT_PRISON_GOT_KEY_FROM_TRAINER_4
	sif true
		jumptext .after_give_key_text
	writetext .give_key_text
	writehalfword EVENT_PRISON_GOT_KEY_FROM_TRAINER_4
	jump PrisonF1_TrainerGiveKey

.before_battle_text
	ctxt "Mi serve spazio."
	done

.battle_won_text
	ctxt "Hai appena fatto"
	line "un grosso errore,"
	cont "piccoletto."
	done

.give_key_text
	ctxt "Se mi togli di"
	line "mano questa chiave"
	para "arrugginita, ti"
	line "lascio in pace."
	sdone

.after_give_key_text
	ctxt "Sparisci!"
	done

PrisonF1_Trainer_5:
	trainer EVENT_PRISON_F1_TRAINER_5, MINER, 1, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	opentext
	checkevent EVENT_PRISON_GOT_KEY_FROM_TRAINER_5
	sif true
		jumptext .after_give_key_text
	writetext .give_key_text
	writehalfword EVENT_PRISON_GOT_KEY_FROM_TRAINER_5
	jump PrisonF1_TrainerGiveKey

.before_battle_text
	ctxt "Sei a caccia di"
	line "informazioni?"

	para "Che ne dici invece"
	line "di una lotta?"
	done

.battle_won_text
	ctxt "Però, sei forte!"
	done

.give_key_text
	ctxt "Eh, era tanto che"
	line "non provavo il"
	para "brivido di una"
	line "lotta."

	para "E scusa, ma non ho"
	line "informazioni utili"
	para "per te, davvero."

	para "Però una chiave ce"
	line "l'ho, da qualche"
	cont "parte."
	sdone

.after_give_key_text
	ctxt "Vattene via!"
	done

PrisonF1_Trainer_6:
	trainer EVENT_PRISON_F1_TRAINER_6, BIRD_KEEPER, 8, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	opentext
	checkevent EVENT_PRISON_GOT_KEY_FROM_TRAINER_6
	sif true
		jumptext .after_give_key_text
	writetext .give_key_text
	writehalfword EVENT_PRISON_GOT_KEY_FROM_TRAINER_6
	jump PrisonF1_TrainerGiveKey

.before_battle_text
	ctxt "Ehilà, amico!"
	done

.battle_won_text
	ctxt "Che è successo?"
	done

.give_key_text
	ctxt "Non ci credo, dopo"
	line "tutto quello che"
	cont "abbiamo passato!"

	para "Ti prego, prendi"
	line "la chiave e vai!"
	sdone

.after_give_key_text
	ctxt "Non dire altro,"
	line "lasciami stare!"
	done

PrisonF1_Trainer_7:
	trainer EVENT_PRISON_F1_TRAINER_7, SAILOR, 5, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	scall .PrisonF1_Trainer_7_GivesKey
	check_just_battled
	sif false
		end
	readpersonxy 15, wScriptBuffer
	writebyte 34 + 4
	comparevartobyte wScriptBuffer
	sif !=, 2
		end
	writebyte 4 + 4
	comparevartobyte wScriptBuffer + 1
	sif !=, 2
		end
	checkcode VAR_FACING
	sif =, RIGHT, then
		applymovement 8, PrisonF1_BlockableTrainerMovesRight
	selse
		applymovement 8, PrisonF1_BlockableTrainerMovesLeft
	sendif
	end

.PrisonF1_Trainer_7_GivesKey
	opentext
	checkevent EVENT_PRISON_GOT_KEY_FROM_TRAINER_7
	sif true
		jumptext .after_give_key_text
	writetext .give_key_text
	writehalfword EVENT_PRISON_GOT_KEY_FROM_TRAINER_7
	jump PrisonF1_TrainerGiveKey

.before_battle_text
	ctxt "Fa un freddo cane"
	line "qui dentro<...>"
	done

.battle_won_text
	ctxt "Beh, almeno mi"
	line "sono scaldato."
	done

.give_key_text
	ctxt "Se ti do questa"
	line "chiave, te ne vai,"
	cont "per favore?"
	sdone

.after_give_key_text
	ctxt "Io mangio e metto"
	line "su ciccia."
	done

PrisonF1_BlockableTrainerMovesLeft:
	step_left
	step_end

PrisonF1_BlockableTrainerMovesRight:
	step_right
	step_end

PrisonF1_MapEventHeader:: db 0, 0

.Warps: db 11
	warp_def 35, 18, 1, SAXIFRAGE_ISLAND
	warp_def 35, 19, 1, SAXIFRAGE_ISLAND
	warp_def 2, 2, 2, PRISON_PATHS
	warp_def 17, 22, 7, PRISON_PATHS
	warp_def 15, 31, 3, PRISON_PATHS
	warp_def 8, 37, 1, PRISON_F2
	warp_def 12, 34, 1, PRISON_B1F
	warp_def 26, 0, 1, PRISON_BATHS
	warp_def 27, 0, 2, PRISON_BATHS
	warp_def 28, 39, 1, PRISON_WORKOUT
	warp_def 29, 39, 2, PRISON_WORKOUT

.CoordEvents: db 0

.BGEvents: db 13
	signpost 7, 20, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 0
	signpost 5, 34, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 1
	signpost 23, 5, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 7
	signpost 23, 13, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 6
	signpost 27, 19, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 5
	signpost 27, 27, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 4
	signpost 19, 37, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 2
	signpost 27, 35, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 3
	signpost 30, 4, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 8
	signpost 30, 10, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 9
	signpost 2, 19, SIGNPOST_TEXT, PrisonF1CellSignpost
	signpost 30, 22, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 11
	signpost 30, 36, SIGNPOST_JUMPSTDNOSFX, cagekeydoor, 10

.ObjectEvents: db 13
	person_event SPRITE_COOLTRAINER_M, 20, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_GENERICTRAINER, 0, PrisonF1_Trainer_1, -1
	person_event SPRITE_FISHER, 24, 33, SPRITEMOVEDATA_STANDING_RIGHT, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TRAINER, 0, PrisonF1_Trainer_2, -1
	person_event SPRITE_BIKER, 24, 25, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 0, PrisonF1_Trainer_3, -1
	person_event SPRITE_SAILOR, 20, 11, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BROWN, PERSONTYPE_TRAINER, 0, PrisonF1_Trainer_4, -1
	person_event SPRITE_MINER, 32, 13, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 0, PrisonF1_Trainer_5, -1
	person_event SPRITE_BIRDKEEPER, 32, 29, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 0, PrisonF1_Trainer_6, -1
	person_event SPRITE_SAILOR, 2, 35, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 0, PrisonF1_Trainer_7, -1
	person_event SPRITE_PALETTE_PATROLLER, 33, 3, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_SILVER, PERSONTYPE_SCRIPT, 0, PrisonF1BlackPatroller, EVENT_PHLOX_LAB_CEO
	person_event SPRITE_POKE_BALL, 5, 5, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_KEY, EVENT_PRISON_F1_ITEM_CAGE_KEY_1
	person_event SPRITE_POKE_BALL, 16, 2, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, CAGE_KEY, EVENT_PRISON_F1_ITEM_CAGE_KEY_2
	person_event SPRITE_POKE_BALL, 24, 19, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PP_UP, EVENT_PRISON_F1_ITEM_PP_UP
	person_event SPRITE_POKE_BALL, 5, 2, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_ITEMBALL, 1, FLUFFY_COAT, EVENT_PRISON_F1_ITEM_FLUFFY_COAT
	person_event SPRITE_POKE_BALL, 32, 23, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 3, FRIEND_BALL, EVENT_PRISON_F1_ITEM_FRIEND_BALLS
