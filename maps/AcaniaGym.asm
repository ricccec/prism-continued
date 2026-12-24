AcaniaGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AcaniaGym_ToxicCloudText:
	ctxt "Una nube di gas"
	line "tossico blocca"
	cont "la strada."

	para "Attraversarla"
	line "potrebbe essere"
	cont "pericoloso."
	done

AcaniaGymGuide:
	checkflag ENGINE_HAZEBADGE
	sif true
		jumptextfaceplayer .after_badge_text
	jumptextfaceplayer .intro_text

.intro_text
	ctxt "La Capopalestra"
	line "si chiama Ayaka."

	para "È specializzata"
	line "nel tipo Gas."

	para "Evita di"
	line "respirare troppo"
	cont "qui dentro<...>"
	done

.after_badge_text
	ctxt "Grande, l'hai"
	line "battuta."

	para "Purtroppo però il"
	line "tanfo della"
	cont "Palestra resta!"
	done

AcaniaGym_Trainer_1:
	trainer EVENT_ACANIA_GYM_TRAINER_1, BEAUTY, 5, .before_battle_text, .battle_won_text, NULL, .script

.script
	checkevent EVENT_ACANIA_GAS_CLOUD_2
	sif true
		jumptext .gas_cleared_text
	showtext .clearing_gas_text
	disappear 3
	setevent EVENT_ACANIA_GAS_CLOUD_2
	end

.before_battle_text
	ctxt "Uhhh<...>"

	para "Io<...> -cof-"

	para "Sono pronta a"
	line "lottare perché"

	para "-cof- devo"
	line "farlo, mi sa."
	done

.battle_won_text
	ctxt "Ughhhhhh<...>"
	done

.clearing_gas_text
	ctxt "Tolgo il gas"
	line "perché così"
	cont "devo fare<...>"

	para "<...> perché me"
	line "l'ha detto la"
	cont "Capopalestra<...> sì."
	sdone

.gas_cleared_text
	ctxt "Uhhh, non so"
	line "che altro dire."

	para "Ho sonno<...>"
	done

AcaniaGym_Trainer_2:
	trainer EVENT_ACANIA_GYM_TRAINER_2, DELINQUENTF, 2, .before_battle_text, .battle_won_text, NULL, .script

.script
	checkevent EVENT_ACANIA_GAS_CLOUD_1
	sif true
		jumptext .gas_cleared_text
	showtext .clearing_gas_text
	disappear 2
	setevent EVENT_ACANIA_GAS_CLOUD_1
	end

.before_battle_text
	ctxt "Uhhh<...>"

	para "Ah sì, lottiamo,"
	line "perché no?"
	done

.battle_won_text
	ctxt "Mpf!"
	done

.clearing_gas_text
	ctxt "Hai presente il"
	line "gas che ti"
	cont "bloccava?"

	para "Quel problema è"
	line "appena svanito."
	sdone

.gas_cleared_text
	ctxt "Io continuo a"
	line "-cof-"
	cont "allenarmi."
	done

AcaniaGymLeader:
	faceplayer
	opentext
	checkflag ENGINE_HAZEBADGE
	sif true
		jumptext .already_battled_text
	writetext .intro_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer AYAKA, 1
	startbattle
	reloadmapafterbattle
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	setflag ENGINE_HAZEBADGE
	writetext .giving_TM_text
	givetm TM_BURNING_MIST + RECEIVED_TM
	jumptext .got_TM_text

.intro_text
	ctxt "C'è qualcuno?"

	para "OK, capisco<...>"

	para "Un cavaliere con"
	line "la pala in mano?"

	para "No<...> vuoi solo la"
	line "Medaglia della"
	cont "mia Palestra."

	para "Che noia<...>"
	line "-sbadiglio-"

	para "Beh, secondo la"
	line "mia fittissima"
	para "agenda, ho tempo"
	line "per una lotta."
	cont "Quindi sì, OK."

	para "Sono Ayaka e uso"
	line "i #mon Gas."

	para "OK, togliamoci"
	line "il pensiero."
	sdone

.battle_won_text
	ctxt "-cof-"

	para "Beh, questa è"
	line "stata diversa."

	para "Mah."

	para "Oh, va bene, ecco"
	line "la tua, aspetta<...>"

	para "Com'è che si"
	line "chiama questa"
	cont "Medaglia?"

	para "Foschia?"

	para "Chi ha scelto un"
	line "nome così"
	cont "stupido?"

	para "Io?"

	para "Ah, OK allora."
	done

.got_badge_text
	ctxt "<PLAYER> riceve la"
	line "Medaglia Foschia."
	done

.giving_TM_text
	ctxt "Prendi anche"
	line "questa MT."
	sdone

.got_TM_text
	ctxt "Questa MT è"
	line "Nebbiardente."

	para "Fa, uhh<...>"

	para "Mi fa male il"
	line "cervello. Scoprilo"
	cont "da te."
	done

.already_battled_text
	ctxt "Beh, ora mi"
	line "sdraio un po',"
	para "finché non arriva"
	line "il prossimo"
	cont "Allenatore."

	para "Potrebbe volerci"
	line "un bel po'."

	para "Pazienza!"

	para "Vai a lottare con"
	line "altra gente,"
	cont "per favore."
	done

AcaniaGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $d, $4, 5, ACANIA_DOCKS
	warp_def $d, $5, 5, ACANIA_DOCKS

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 6
	person_event SPRITE_SUDOWOODO, 7, 7, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXT, 0, AcaniaGym_ToxicCloudText, EVENT_ACANIA_GAS_CLOUD_1
	person_event SPRITE_SUDOWOODO, 5, 7, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_TEXT, 0, AcaniaGym_ToxicCloudText, EVENT_ACANIA_GAS_CLOUD_2
	person_event SPRITE_GYM_GUY, 11, 7, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, AcaniaGymGuide, -1
	person_event SPRITE_BUENA, 4, 3, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 0, AcaniaGym_Trainer_1, -1
	person_event SPRITE_DELINQUENTF, 5, 1, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_TRAINER, 0, AcaniaGym_Trainer_2, -1
	person_event SPRITE_AYAKA, 1, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, AcaniaGymLeader, -1
