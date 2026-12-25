HaywardCity_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1

	dbw 5, .set_fly_flag

.set_fly_flag
	setflag ENGINE_FLYPOINT_HAYWARD_CITY
	return

HaywardCity_GoldToken:
	dw EVENT_HAYWARD_CITY_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

HaywardCity_GoldEgg:
	dw EVENT_HIDDEN_GOLD_EGG
	db GOLD_EGG

HaywardCityLabSign:
	ctxt "Laboratorio di"
	next "paleosismologia."
	done

HaywardCityIllegibleSign:
	ctxt "Il cartello è"
	line "pieno di"
	cont "graffiti."

	para "Non si legge"
	line "più niente."
	done

HaywardCityMagnetTrainSign:
	signpostheader 8
	done

HaywardCityNPC1:
	ctxt "Non riesco a"
	line "leggere quel"
	para "cartello! Che"
	line "rabbia!"
	done

HaywardCityNPC2:
	ctxt "Questa città è"
	line "proprio cambiata."

	para "Non mi sento al"
	line "sicuro in giro"
	para "senza un #mon"
	line "che mi protegga."
	done

HaywardCity_PaletteBlue:
	trainer EVENT_HAYWARD_CITY_TRAINER_1, PATROLLER, 19, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	callasm .check_wearing_suit
	sif true
		jumptext .already_wearing_suit_text
	opentext
	writetext .offer_suit_text
	yesorno
	sif false
		jumptext .declined_text
	callasm .give_suit
	jumptext .put_on_suit_text

.check_wearing_suit
	ld a, [wPlayerGender]
	and $e
	cp $c
	sbc a
	inc a
	ldh [hScriptVar], a
	ret

.give_suit
	ld a, [wPlayerGender]
	and $f1
	add $c
	ld [wPlayerGender], a
	jp ReplaceKrisSprite

.before_battle_text
	ctxt "Oh, sei tu."

	para "Stavo riflettendo"
	line "sulla nostra"
	para "storia di"
	line "fallimenti."

	para "E pensare che"
	line "tutto è iniziato"
	para "qui, in questa"
	line "città<...>"

	para "Prima di me, il"
	line "grande Red"
	para "Patroller prese"
	line "il comando del"
	para "Team Rocket, poi"
	line "un certo Brown"
	para "mise fine a"
	line "tutto."

	para "Da cinque anni"
	line "lui cerca di"
	para "raccogliere i"
	line "pezzi."

	para "Ma ora gli altri"
	line "Palette Patroller"
	para "non vogliono più"
	line "saperne delle"
	para "nostre ambizioni."
	line "Tocca tutto a me."

	para "Vediamo se sei"
	line "all'altezza di"
	para "diventare un"
	line "patroller"
	cont "onorario."

	para "La mia squadra è"
	line "cresciuta"
	para "dall'ultima"
	line "volta."
	done

.battle_won_text
	ctxt "Ehi, hai tutto il"
	line "mio rispetto."
	done

.put_on_suit_text
	ctxt "Ti sta benissimo!"

	para "La tuta è bella"
	line "stretta: per"
	para "toglierla dovrai"
	line "andare al salone"
	para "di Oxalis City."

	para "Ma non vedo"
	line "perché dovresti"
	cont "togliertela!"
	done

.offer_suit_text
	ctxt "Ora che sei"
	line "Palette Patroller"
	cont "onorario<...>"

	para "Vuoi indossare la"
	line "nostra divisa?"

	para "Starai benissimo"
	line "nello span--"

	para "Cioè, nel"
	line "completo."

	para "Ti interessa?"
	done

.declined_text
	ctxt "Nessun problema."

	para "La tengo da parte"
	line "nel caso tu"
	cont "cambiassi idea."
	done

.already_wearing_suit_text
	ctxt "Ti sta benissimo!"

	para "È come guardarsi"
	line "allo specchio!"
	done

HaywardCity_MapEventHeader:: db 0, 0

.Warps
	db 9
	warp_def $f, $d, 1, HAYWARD_MART_F1
	warp_def $f, $10, 5, HAYWARD_MART_F1
	warp_def $17, $20, 1, HAYWARD_EARTHQUAKE_LAB
	warp_def $d, $1d, 1, HAYWARD_MAWILE
	warp_def $21, $10, 1, ROUTE_52_GATE
	warp_def $17, $1b, 1, HAYWARD_POKECENTER
	warp_def $b, $4, 1, RIJON_HIDDEN_BASEMENT
	warp_def $d, $1, 1, HAYWARD_HOUSE
	warp_def $21, $11, 1, ROUTE_52_GATE

.CoordEvents
	db 0

.BGEvents
	db 5
	signpost 25, 35, SIGNPOST_LOAD, HaywardCityLabSign
	signpost 19, 23, SIGNPOST_TEXT, HaywardCityIllegibleSign
	signpost 22, 10, SIGNPOST_ITEM, HaywardCity_GoldToken
	signpost 11, 8, SIGNPOST_ITEM, HaywardCity_GoldEgg
	signpost  8, 21, SIGNPOST_LOAD, HaywardCityMagnetTrainSign

.ObjectEvents
	db 4
	person_event SPRITE_LASS, 19, 20, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HaywardCityNPC1, -1
	person_event SPRITE_FISHER, 16, 32, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, HaywardCityNPC2, -1
	person_event SPRITE_PALETTE_PATROLLER, 12, 9, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 0, HaywardCity_PaletteBlue, -1
	person_event SPRITE_POKE_BALL,  9, 23, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, KINGS_ROCK, EVENT_HAYWARD_CITY_ITEM_KINGS_ROCK
