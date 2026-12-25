HeathGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

HeathGym_GoldToken:
	dw EVENT_HEATH_GYM_HIDDENITEM_GOLD_TOKEN
	db GOLD_TOKEN

HeathGymGuide:
	checkflag ENGINE_NATUREBADGE
	sif false
		jumptextfaceplayer .before_badge_text
	jumptextfaceplayer .after_badge_text

.before_badge_text
	ctxt "Yo, sfidante!"

	para "Rinji prende sul"
	line "serio i suoi"
	para "doveri di"
	line "Capopalestra."

	para "Lo ispira la"
	line "natura, e il"
	cont "mondo naturale"
	cont "che lo circonda."
	done

.after_badge_text
	ctxt "Ben fatto!"

	para "Rinji è un"
	line "maestro di"
	para "concentrazione,"
	line "ma l'hai battuto!"
	done

HeathGym_Trainer_1:
	trainer EVENT_HEATH_GYM_TRAINER_1, BEAUTY, 1, .before_battle_text, .battle_won_text

	ctxt "Nella vita mi va"
	line "sempre tutto alla"
	cont "perfezione<...>"

	para "Tranne stavolta."
	done

.before_battle_text
	ctxt "Ihih!"

	para "Non puoi battere"
	line "i miei #mon"
	cont "di tipo Erba!"
	done

.battle_won_text
	ctxt "Non sono abituata"
	line "a perdere!"
	done

HeathGym_Trainer_2:
	trainer EVENT_HEATH_GYM_TRAINER_2, YOUNGSTER, 3, .before_battle_text, .battle_won_text

	ctxt "Che resti tra me"
	line "e te<...>"

	para "Sono qui solo per"
	line "le ragazze"
	cont "carine!"
	done

.before_battle_text
	ctxt "I #mon di tipo"
	line "Erba sono così"
	cont "sottovalutati."

	para "Guarda!"
	done

.battle_won_text
	ctxt "Hai dimostrato"
	line "quanto vali<...>"
	done

HeathGym_Trainer_3:
	trainer EVENT_HEATH_GYM_TRAINER_3, SCHOOLBOY, 1, .before_battle_text, .battle_won_text

	ctxt "Avrei qualcosa da"
	line "imparare!"
	done

.before_battle_text
	ctxt "Questa scuola è"
	line "la mia preferita!"
	done

.battle_won_text
	ctxt "Urrgggh!"
	done

HeathGym_Trainer_4:
	trainer EVENT_HEATH_GYM_TRAINER_4, TWINS, 1, .before_battle_text, .battle_won_text

	ctxt "Emy: Sei proprio"
	line "forte! Stammi"
	cont "bene."
	done

.before_battle_text
	ctxt "Emy: Ciao!"

	para "Vuoi conoscere i"
	line "nostri #mon?"
	done

.battle_won_text
	ctxt "Emy e Mary:"
	line "2 contro 1<...>"

	para "È giusto?"
	done

HeathGym_Trainer_4_OutOfRangeTwin:
	ctxt "Mary: Forse"
	line "dovremmo chiedere"
	para "a Rinji di"
	line "aiutarci di più."
	done

HeathGymLeader:
	faceplayer
	checkflag ENGINE_NATUREBADGE
	sif true
		jumptext .already_defeated_text
	showtext .introduction_text
	winlosstext .battle_won_text, 0
	loadtrainer RINJI, RINJI_GYM
	startbattle
	reloadmapafterbattle
	setflag ENGINE_NATUREBADGE
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	waitbutton
	playmapmusic
	writetext .after_badge_text
	playmusic MUSIC_HEATH_GYM
	buttonsound
	givetm TM_RAZOR_LEAF + RECEIVED_TM
	jumptext .got_TM_text

.introduction_text
	ctxt "Sono Rinji."

	para "Io sono tutt'uno"
	line "con la natura, e"
	para "la natura è"
	line "tutt'uno con me."

	para "E tu?"

	para "Senti la natura"
	line "intorno a te?"

	para "Devi imparare a"
	line "vivere con lei,"
	cont "non solo in lei."
	sdone

.battle_won_text
	ctxt "Hmm<...>"

	para "Spero che tu"
	line "abbia imparato ad"
	para "apprezzare il"
	line "mondo com'è."

	para "Porta con te"
	line "questa Medaglia."
	done

.got_badge_text
	ctxt "<PLAYER> ottiene"
	line "la Medaglia"
	cont "Natura."
	done

.after_badge_text
	ctxt "Con la Medaglia"
	line "Natura, la natura"
	cont "ti rispetterà"
	cont "fino al livello"
	cont "40."

	para "Prendi anche"
	line "questo."
	done

.got_TM_text
	ctxt "La MT57 contiene"
	line "Foglielama!"

	para "Il potere della"
	line "natura ti"
	para "assisterà con"
	line "questa."

	para "Ha anche più"
	line "probabilità di"
	cont "brutti colpi!"
	done

.already_defeated_text
	ctxt "Un tempo questa"
	line "regione era tutta"
	cont "natura, ma ormai"
	cont "è quasi sparita."

	para "Inaccettabile!"
	done

HeathGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 3, 9, 1, HEATH_GYM_GATE
	warp_def 15, 35, 1, HEATH_GYM_HOUSE

.CoordEvents
	db 0

.BGEvents
	db 1
	signpost 9, 33, SIGNPOST_ITEM, HeathGym_GoldToken

.ObjectEvents
	db 7
	person_event SPRITE_BUGSY, 6, 5, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 1, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, HeathGymLeader, -1
	person_event SPRITE_BEAUTY, 24, 35, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, HeathGym_Trainer_1, -1
	person_event SPRITE_YOUNGSTER, 32, 11, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, HeathGym_Trainer_2, -1
	person_event SPRITE_SCHOOLBOY, 20, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 3, HeathGym_Trainer_3, -1
	person_event SPRITE_TWIN, 16, 24, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_GENERICTRAINER, 1, HeathGym_Trainer_4, -1
	person_event SPRITE_TWIN, 16, 25, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 1, HeathGym_Trainer_4_OutOfRangeTwin, -1
	person_event SPRITE_GYM_GUY, 4, 17, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, HeathGymGuide, -1
