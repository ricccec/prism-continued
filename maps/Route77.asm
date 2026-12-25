Route77_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route77HiddenItem:
	dw EVENT_ROUTE_77_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route77IslandSignNorth:
	signpostheader 5
	done

Route77IslandSignSouth:
	signpostheader 7
	done

Route77Guard_AfterIlk:
	faceplayer
	checkevent EVENT_GOT_HM02
	sif false, then
		opentext
		writetext .give_HM_text
		givetm HM_FLY + RECEIVED_TM
		setevent EVENT_GOT_HM02
	sendif
	jumptext .regular_text

.regular_text
	ctxt "Oh, di nuovo qui!"

	para "Il Prof. Ilk mi ha"
	line "raccontato tutto."

	para "In bocca al lupo!"
	done

.give_HM_text
	ctxt "Pare che tu abbia"
	line "il permesso di"
	cont "passare."

	para "La prossima volta"
	line "usa questa MN per"
	para "arrivare prima a"
	line "Cresta Caper!"
	sdone

Route77Guard_BeforeIlk:
	faceplayer
	checkflag ENGINE_MIDNIGHTBADGE
	sif false
		jumptext .no_badge_text
	checkevent EVENT_GOT_HM02
	sif false, then
		opentext
		writetext .no_clearance_text
		givetm HM_FLY + RECEIVED_TM
		setevent EVENT_GOT_HM02
	sendif
	jumptext .after_HM_text

.no_clearance_text
	ctxt "Senza un permesso"
	line "valido non posso"
	cont "farti passare."

	para "C'è stato un"
	line "brutto terremoto."

	para "Se solo un esperto"
	line "potesse darci una"
	cont "mano<...>"

	para "Tipo quel tale<...>"
	line "Come si chiama,"
	cont "<``>Prof. Silk<''>?"

	para "<...>"

	para "Che? Ah, si chiama"
	line "Prof. Ilk?"

	para "Conosci quel"
	line "professore matto?"

	para "Forse può aiutarci"
	line "in questa"
	cont "situazione."

	para "Conosce questa"
	line "strana regione"
	cont "meglio di me."

	para "<...>"

	para "E va bene,"
	line "affare fatto."

	para "Questa MN ti farà"
	line "tornare a Cresta"
	para "Caper molto più"
	line "in fretta."
	sdone

.after_HM_text
	ctxt "La MN02 è Volo."

	para "I tuoi #mon"
	line "potranno portarti"
	para "in volo nei posti"
	line "importanti già"
	cont "visitati!"

	para "Puoi raggiungere"
	line "ogni città o luogo"
	para "segnato sulla"
	line "Cartina con un"
	cont "rombo nero."

	para "Parla col Prof."
	line "Ilk e ti farò"
	para "avere il permesso"
	line "di passare."
	done

.no_badge_text
	ctxt "Ho l'ordine di"
	line "sorvegliare il"
	cont "ponte, per ora."

	para "Con qualche"
	line "Medaglia in più,"
	para "forse mi sentirei"
	line "di farti passare."
	done

Route77_Trainer_1:
	trainer EVENT_ROUTE_77_TRAINER_1, FISHER, 2, .before_battle_text, .battle_won_text

	ctxt "Ora amplio la mia"
	line "collezione."
	done

.before_battle_text
	ctxt "Oggi abboccano"
	line "tutti!"
	done

.battle_won_text
	ctxt "Splash!"
	done

Route77_Trainer_2:
	trainer EVENT_ROUTE_77_TRAINER_2, FISHER, 3, .before_battle_text, .battle_won_text

	ctxt "Non è abbastanza"
	line "grosso?"
	done

.before_battle_text
	ctxt "Che pesca ENORME!"

	para "Ma GUARDA qua!"
	done

.battle_won_text
	ctxt "Eh<...> Cosa?"
	done

Route77_Trainer_3:
	trainer EVENT_ROUTE_77_TRAINER_3, FISHER, 4, .before_battle_text, .battle_won_text

	ctxt "Altro che"
	line "allenare: li pesco"
	cont "già forti!"
	done

.before_battle_text
	ctxt "Ho pescato due"
	line "grossi #mon!"
	done

.battle_won_text
	text "AHI!"
	done

Route77_Trainer_4:
	trainer EVENT_ROUTE_77_TRAINER_4, YOUNGSTER, 4, .before_battle_text, .battle_won_text

	ctxt "Li ho liberati in"
	line "natura."
	done

.before_battle_text
	ctxt "Questi dovevo"
	line "proprio prenderli<...>"
	done

.battle_won_text
	ctxt "Uff, non vale."
	done

Route77_Trainer_5:
	trainer EVENT_ROUTE_77_TRAINER_5, CAMPER, 1, .before_battle_text, .battle_won_text

	ctxt "Mmm<...> Coi miei"
	line "#mon caldi KO,"
	cont "avrò freddo."

	para "<...>"

	para "Dici che dovrei"
	line "andare al Centro"
	cont "#mon?"

	para "No, li curerò in"
	line "modo naturale."
	done

.before_battle_text
	ctxt "Campeggiare"
	line "all'aperto, che"
	cont "meraviglia."
	done

.battle_won_text
	ctxt "Beh, ora chi mi"
	line "scalda?"
	done

Route77_Trainer_6:
	trainer EVENT_ROUTE_77_TRAINER_6, PICNICKER, 4, .before_battle_text, .battle_won_text

	ctxt "Forse dovevo"
	line "allenarli un po'"
	cont "prima<...>"
	done

.before_battle_text
	ctxt "Ho appena preso"
	line "tre #mon!"

	para "Ora li faccio"
	line "lottare!"
	done

.battle_won_text
	ctxt "Beh, almeno è"
	line "stato divertente."
	done

Route77_MapEventHeader:: db 0, 0

.Warps: db 6
	warp_def 73, 10, 1, MILOS_F1
	warp_def 21, 13, 1, ROUTE_77_JEWELERS
	warp_def 51, 7, 3, ROUTE_77_DAYCARE_HOUSE
	warp_def 69, 5, 1, ROUTE_77_POKECENTER
	warp_def 73, 9, 1, MILOS_F1
	warp_def 5, 11, 3, TORENIA_GATE

.CoordEvents: db 0

.BGEvents: db 4
	signpost 9, 13, SIGNPOST_JUMPSTD, qrcode, QR_ROUTE_77
	signpost 25, 4, SIGNPOST_ITEM, Route77HiddenItem
	signpost 23,  9, SIGNPOST_LOAD, Route77IslandSignNorth
	signpost 43,  9, SIGNPOST_LOAD, Route77IslandSignSouth

.ObjectEvents: db 13
	person_event SPRITE_FISHER, 30, 10, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, Route77_Trainer_1, -1
	person_event SPRITE_FISHER, 37, 8, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, Route77_Trainer_2, -1
	person_event SPRITE_FISHER, 44, 13, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, Route77_Trainer_3, -1
	person_event SPRITE_YOUNGSTER, 63, 1, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, Route77_Trainer_4, -1
	person_event SPRITE_YOUNGSTER, 23, 11, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, Route77_Trainer_5, -1
	person_event SPRITE_PICNICKER, 57, 13, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 5, Route77_Trainer_6, -1
	person_event SPRITE_BOULDER, 69, 9, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_JUMPSTD, 0, strengthboulder, -1
	person_event SPRITE_OFFICER, 50, 17, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 3, Route77Guard_AfterIlk, -1
	person_event SPRITE_OFFICER, 40, 11, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, Route77Guard_BeforeIlk, EVENT_ILK_EARTHQUAKE
	person_event SPRITE_POKE_BALL, 73, 1, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TMHMBALL, TM_CURSE, 0, EVENT_ROUTE_77_TM03
	person_event SPRITE_FRUIT_TREE, 15, 12, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_FRUITTREE, 0, LEPPA_TREE_1, -1
	person_event SPRITE_POKE_BALL, 13, 1, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, TWISTEDSPOON, EVENT_ROUTE_77_ITEM_TWISTEDSPOON
	person_event SPRITE_POKE_BALL, 7, 5, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, HYPER_POTION, EVENT_ROUTE_77_ITEM_HYPER_POTION
