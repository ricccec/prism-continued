SaxifrageGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_TILES, .set_lights

.set_lights
	checkevent EVENT_SAXIFRAGE_LIGHT_ON_1
	sif false
		return
	scall SaxifrageGym_LightsOn1
	checkevent EVENT_SAXIFRAGE_LIGHT_ON_2
	sif false
		return
	scall SaxifrageGym_LightsOn2
	checkevent EVENT_SAXIFRAGE_LIGHT_ON_3
	sif false
		return
	scall SaxifrageGym_LightsOn3
	return

SaxifrageGym_LightsOn1:
	changeblock 6, 6, $d
	changeblock 8, 6, $1b
	changeblock 6, 8, $e
	end

SaxifrageGym_LightsOn2:
	changeblock 4, 4, $1d
	changeblock 4, 6, $e
	changeblock 6, 4, $1c
	end

SaxifrageGym_LightsOn3:
	changeblock 2, 0, $5
	changeblock 4, 0, $4
	changeblock 6, 0, $6
	changeblock 2, 2, $10
	changeblock 4, 2, $11
	changeblock 6, 2, $12
	end

SaxifrageGym_Trainer_1:
	trainer EVENT_SAXIFRAGE_GYM_TRAINER_1, GUITARISTF, 1, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	checkevent EVENT_SAXIFRAGE_LIGHT_ON_3
	sif true
		jumptext .after_battle_text
	opentext
	writetext .turn_lights_on_text
	playsound SFX_ENTER_DOOR
	scall SaxifrageGym_LightsOn3
	setevent EVENT_SAXIFRAGE_LIGHT_ON_3
	reloadmappart
	appear 2
	closetextend

.before_battle_text
	ctxt "Per te è la fine!"
	done

.battle_won_text
	ctxt "Cosa?!"
	done

.turn_lights_on_text
	ctxt "Io non ti ho"
	line "fermato<...>"

	para "Ma la nostra capa"
	line "lo farà di sicuro!"
	sdone

.after_battle_text
	ctxt "Allora, ehm<...>"

	para "Hai una band?"

	para "Posso entrarci?"
	done

SaxifrageGym_Trainer_2:
	trainer EVENT_SAXIFRAGE_GYM_TRAINER_2, GUITARISTF, 2, .before_battle_text, .battle_won_text, NULL, .Script

.Script
	checkevent EVENT_SAXIFRAGE_LIGHT_ON_2
	sif true
		jumptext .after_battle_text
	opentext
	writetext .turn_lights_on_text
	playsound SFX_ENTER_DOOR
	scall SaxifrageGym_LightsOn2
	reloadmappart
	setevent EVENT_SAXIFRAGE_LIGHT_ON_2
	appear 3
	closetextend

.before_battle_text
	ctxt "Mi mancano le jam"
	line "di tutti i giorni"
	cont "dei vecchi tempi."

	para "Sfogherò la mia"
	line "rabbia su di te!"
	done

.battle_won_text
	ctxt "Troppa poca"
	line "rabbia!"
	done

.turn_lights_on_text
	ctxt "Direi che puoi"
	line "lottare col"
	cont "prossimo."
	sdone

.after_battle_text
	ctxt "Cadence una volta"
	line "fu arrestata per"
	para "disturbo della"
	line "quiete pubblica."

	para "Poi le hanno dato"
	line "questa Palestra:"
	para "era la detenuta"
	line "che trattava"
	para "meglio i suoi"
	line "#mon."
	done

SaxifrageGym_Trainer_3:
	trainer EVENT_SAXIFRAGE_GYM_TRAINER_3, GUITARIST, 1, .before_battle_text, .battle_won_text, NULL, .Script

.Script:
	checkevent EVENT_SAXIFRAGE_LIGHT_ON_1
	sif true
		jumptext .after_battle_text
	opentext
	writetext .turn_lights_on_text
	playsound SFX_ENTER_DOOR
	scall SaxifrageGym_LightsOn1
	reloadmappart
	setevent EVENT_SAXIFRAGE_LIGHT_ON_1
	appear 4
	closetextend

.before_battle_text
	ctxt "Alziamo il"
	line "volume!"
	done

.battle_won_text
	ctxt "Fulminato!"
	done

.turn_lights_on_text
	ctxt "Ti svelo il"
	line "prossimo"
	cont "Allenatore."
	sdone

.after_battle_text
	ctxt "In bocca al lupo!"

	para "Ti servirà,"
	line "ahahah!"
	done

SaxifrageGymGuide:
	checkflag ENGINE_RAUCOUSBADGE
	sif true
		jumptextfaceplayer .won_badge_text
	jumptextfaceplayer .guide_text

.guide_text
	ctxt "Ancora ciao!"

	para "Lei è Cadence."

	para "Tempo fa mise su"
	line "una rock band."

	para "Dopo tanti"
	line "fallimenti, hanno"
	para "aperto una"
	line "Palestra tutta"
	para "loro, specializza-"
	line "ta in #mon di"
	cont "tipo Suono."

	para "Ma non ce ne sono"
	line "abbastanza, così"
	para "hanno aggiunto"
	line "anche qualche tipo"
	cont "Elettro."
	done

.won_badge_text
	ctxt "Che lotta"
	line "fragorosa!"

	para "Ho dovuto mettere"
	line "i tappi NRR 33!"
	done

SaxifrageGymLeader:
	checkflag ENGINE_RAUCOUSBADGE
	sif true
		jumptextfaceplayer .already_beaten_text
	faceplayer
	opentext
	writetext .introduction_text
	winlosstext .battle_won_text, 0
	setlasttalked 255
	writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
	loadtrainer CADENCE, CADENCE_GYM
	startbattle
	reloadmapafterbattle
	opentext
	writetext .received_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	writetext .give_TM_text
	givetm TM_HYPER_VOICE + RECEIVED_TM
	setflag ENGINE_RAUCOUSBADGE
	jumptext .after_TM_text

.introduction_text
	ctxt "Come butta?!"

	para "Sono Cadence."

	para "Uso il potere del"
	line "suono per esaltare"
	para "le capacità dei"
	line "miei #mon!"

	para "Il potere del"
	line "suono e della"
	para "musica cambia il"
	line "modo di esibirsi!"

	para "Guardati: tu manco"
	line "saprai la"
	para "differenza tra"
	line "un'onda sinusoida-"
	para "le e un'onda"
	line "quadra!"

	para "Non importa. Ti"
	line "faccio a pezzi!"
	sdone

.battle_won_text
	ctxt "Beh, pare che il"
	line "concerto sia"
	para "finito e io abbia"
	line "chiuso col rock."

	para "Direi che la fiera"
	line "Medaglia Fragore è"
	cont "tua!"
	done

.received_badge_text
	ctxt "<PLAYER> riceve la"
	line "Medaglia Fragore."
	done

.give_TM_text
	ctxt "Ecco una MT che ti"
	line "dà il potere del"
	cont "suono!"
	sdone

.after_TM_text
	ctxt "La MT79 è"
	line "Granvoce!"

	para "Un potente attacco"
	line "sonoro che farà"
	para "rimbombare le"
	line "orecchie del"
	cont "nemico!"
	done

.already_beaten_text
	ctxt "Mi metto a"
	line "scrivere canzoni"
	cont "nuove!"

	para "I miei #mon"
	line "possono aiutarmi a"
	para "comporre il pezzo"
	line "rock perfetto!"
	done

SaxifrageGym_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 2
	warp_def $d, $5, 2, SAXIFRAGE_ISLAND
	warp_def $d, $4, 2, SAXIFRAGE_ISLAND

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 5
	person_event SPRITE_CADENCE, 1, 4, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, SaxifrageGymLeader, EVENT_NOT | EVENT_SAXIFRAGE_LIGHT_ON_3
	person_event SPRITE_GUITARISTF, 5, 5, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 0, SaxifrageGym_Trainer_1, EVENT_NOT | EVENT_SAXIFRAGE_LIGHT_ON_2
	person_event SPRITE_GUITARISTF, 7, 7, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TRAINER, 0, SaxifrageGym_Trainer_2, EVENT_NOT | EVENT_SAXIFRAGE_LIGHT_ON_1
	person_event SPRITE_ROCKER, 9, 3, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_TRAINER, 0, SaxifrageGym_Trainer_3, -1
	person_event SPRITE_GYM_GUY, 10, 7, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, SaxifrageGymGuide, -1
