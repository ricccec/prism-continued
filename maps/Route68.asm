Route68_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

Route68HiddenItem:
	dw EVENT_ROUTE_68_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

Route68DirectionsSign:
	ctxt "<LEFT> Moli di Acania"
	next "<RIGHT> Confine Rijon"
	next "  (Hayward City)"
	done

Route68_Trainer_1:
	trainer EVENT_ROUTE_68_TRAINER_1, OFFICER, 4, .before_battle_text, .battle_won_text

	ctxt "Non creare guai"
	line "a Rijon, mi"
	cont "raccomando."

	para "Naljo ha già una"
	line "brutta fama da"
	cont "quelle parti."
	done

.before_battle_text
	ctxt "Pensi di lasciare"
	line "Naljo?"

	para "Sei all'altezza?"
	done

.battle_won_text
	ctxt "Direi di sì."
	done

Route68_Trainer_2:
	trainer EVENT_ROUTE_68_TRAINER_2, SWIMMERM, 15, .before_battle_text, .battle_won_text

	ctxt "In che senso"
	line "<``>Naljo non te la"
	cont "consiglio<''>?"
	done

.before_battle_text
	ctxt "Vengo da Rijon,"
	line "sono qui per"
	cont "scoprire Naljo."
	done

.battle_won_text
	ctxt "Ah sì, mi piace"
	line "anche lottare con"
	cont "la gente di Naljo."
	done

Route68_Trainer_3:
	trainer EVENT_ROUTE_68_TRAINER_3, SWIMMERM, 14, .before_battle_text, .battle_won_text

	ctxt "Qui l'acqua è più"
	line "limpida che in"
	para "ogni altro posto"
	line "di Naljo."

	para "Si vedono i"
	line "#mon nuotare"
	cont "sotto di noi!"
	done

.before_battle_text
	ctxt "È il mio posto"
	line "preferito per"
	cont "nuotare!"
	done

.battle_won_text
	ctxt "Ops."
	done

Route68_Trainer_4:
	trainer EVENT_ROUTE_68_TRAINER_4, SWIMMERF, 10, .before_battle_text, .battle_won_text

	ctxt "Io la testa non"
	line "la immergo mai."

	para "Mi si scioglie"
	line "il trucco!"
	done

.before_battle_text
	ctxt "Quando nuoto"
	line "cerco di non"
	para "mettere la testa"
	line "sott'acqua."
	done

.battle_won_text
	ctxt "Che batosta."
	done

Route68_Trainer_5:
	trainer EVENT_ROUTE_68_TRAINER_5, SWIMMERF, 11, .before_battle_text, .battle_won_text

	ctxt "C'è chi vola, chi"
	line "scava, chi nuota."

	para "Per me, il nuoto."
	done

.before_battle_text
	ctxt "Meno male che c'è"
	line "la città dei moli."

	para "Mi riposo a metà"
	line "nuotata tra"
	cont "Hayward e Torenia."
	done

.battle_won_text
	ctxt "Beh, questa sì"
	line "che mi ha sfinita."
	done

Route68_MapEventHeader:: db 0, 0

.Warps: db 1
	warp_def 5, 49, 1, NALJO_BORDER_WEST

.CoordEvents: db 0

.BGEvents: db 2
	signpost 7, 51, SIGNPOST_LOAD, Route68DirectionsSign
	signpost 14, 22, SIGNPOST_ITEM, Route68HiddenItem

.ObjectEvents: db 7
	person_event SPRITE_OFFICER, 6, 48, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 1, Route68_Trainer_1, -1
	person_event SPRITE_SWIMMER_GUY, 13, 30, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_GENERICTRAINER, 1, Route68_Trainer_2, -1
	person_event SPRITE_SWIMMER_GUY, 6, 9, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 3, Route68_Trainer_3, -1
	person_event SPRITE_SWIMMER_GIRL, 11, 16, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_GENERICTRAINER, 3, Route68_Trainer_4, -1
	person_event SPRITE_SWIMMER_GIRL, 6, 34, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_GENERICTRAINER, 3, Route68_Trainer_5, -1
	person_event SPRITE_FRUIT_TREE, 11, 10, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_FRUITTREE, 0, SITRUS_TREE_1, -1
	person_event SPRITE_POKE_BALL, 7, 16, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, ELIXIR, EVENT_ROUTE_68_ITEM_ELIXIR
