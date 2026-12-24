GoldenrodGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

GoldenrodGymSign:
	ctxt "Palestra di"
	line "Fiordoropoli"

	para "Capopalestra:"
	line "Whitney"
	done

GoldenrodGymGuide:
	ctxt "Yo!"

	para "Whitney è sempre"
	line "passata per una"
	cont "frignona<...>"

	para "<...>ma si è fatta"
	line "tosta davvero!"

	para "Prima puntava sui"
	line "tipi Normale, ora"
	para "usa i tipi"
	line "Folletto per"
	para "coprirne le"
	line "debolezze!"
	done

GoldenrodGym_Trainer_1:
	trainer EVENT_GOLDENROD_GYM_TRAINER_1, BEAUTY, 3, .before_battle_text, .battle_won_text

	ctxt "Per battermi devi"
	line "essere davvero"
	cont "in gamba!"

	para "Non fermarti mai!"
	done

.before_battle_text
	ctxt "Non vedo l'ora di"
	line "vedere i tuoi"
	para "#mon"
	line "carini!"

	para "I miei non si"
	line "tratterranno!"
	done

.battle_won_text
	ctxt "Oh, tutto qui?"
	done

GoldenrodGym_Trainer_2:
	trainer EVENT_GOLDENROD_GYM_TRAINER_2, BEAUTY, 4, .before_battle_text, .battle_won_text

	ctxt "I #mon Normale"
	line "imparano ogni tipo"
	para "di mossa dalle"
	line "MT."
	done

.before_battle_text
	ctxt "Dai il massimo,"
	line "perché io lo"
	cont "farò!"
	done

.battle_won_text
	ctxt "Oh, no!"
	done

GoldenrodGymLeader:
	faceplayer
	opentext
	checkevent EVENT_WHITNEY_HOLDING_MAGNET_PASS
	sif true, then
		writetext .try_give_pass_again_text
		clearevent EVENT_WHITNEY_HOLDING_MAGNET_PASS
	selse
		checkflag ENGINE_PLAINBADGE
		sif true
			jumptext .already_battled_text
		writetext .before_battle_text
		winlosstext .battle_won_text, 0
		setlasttalked 255
		writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
		loadtrainer WHITNEY, 1
		startbattle
		reloadmapafterbattle
		playmapmusic
		opentext
		writetext .got_badge_text
		playwaitsfx SFX_TCG2_DIDDLY_5
		setflag ENGINE_PLAINBADGE
		playmusic MUSIC_JOHTO_GYM
		writetext .after_battle_text
	sendif
	giveitem MAGNET_PASS, 1
	opentext
	writetext .gave_magnet_pass_text
	playwaitsfx SFX_ITEM
	sif true
		jumptext .after_magnet_pass_text
	writetext .full_pack_text
	setevent EVENT_WHITNEY_HOLDING_MAGNET_PASS
	endtext

.before_battle_text
	ctxt "Ciao! Sono"
	line "Whitney!"

	para "Mi sono data ai"
	line "#mon anni fa"
	para "perché lo facevano"
	line "tutti!"

	para "A quanto pare non"
	line "era solo una moda!"

	para "Negli anni sono"
	line "diventata più"
	para "carina e più"
	line "forte: se vuoi la"
	para "mia medaglia,"
	line "dovrai sudartela!"
	sdone

.battle_won_text
	ctxt "Ehi, niente"
	line "male!"

	para "Non piangerò. La"
	line "mia medaglia è"
	cont "tua, meritata!"
	done

.got_badge_text
	ctxt "<PLAYER> ottiene la"
	line "Medaglia Pianura."
	done

.after_battle_text
	ctxt "Ho finito le MT,"
	line "quindi prendi"
	para "questo al loro"
	line "posto."
	sdone

.gave_magnet_pass_text
	ctxt "Whitney ti dà un"
	line "Magnetopass!"
	done

.after_magnet_pass_text
	ctxt "Col Magnetopass"
	line "puoi prendere il"
	para "Magnetotreno tra"
	line "Johto e Kanto"
	para "tutte le volte che"
	line "vuoi!"

	para "Ci andrei io, ma"
	line "qualcuno deve"
	para "mandare avanti la"
	line "Palestra!"

	para "Soprattutto se la"
	line "Lega mi farà"
	para "cambiare tipo,"
	line "come è toccato a"
	cont "Jasmine<...>"

	para "Non è colpa mia se"
	line "continuano a cam-"
	para "biare tipo ai miei"
	line "adorabili #mon"
	cont "Normale!"
	done

.full_pack_text
	ctxt "Non hai spazio,"
	line "quindi te lo tengo"
	para "io finché non ne"
	line "fai, ok?"
	done

.try_give_pass_again_text
	ctxt "Hai fatto spazio,"
	line "adesso?"
	sdone

.already_battled_text
	ctxt "Sono felice di"
	line "poter lottare con"
	para "grandi Allenatori"
	line "come te!"
	done

GoldenrodGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $f, $4, 1, GOLDENROD_CITY
	warp_def $f, $5, 1, GOLDENROD_CITY

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 13, 2, SIGNPOST_TEXT, GoldenrodGymSign
	signpost 13, 7, SIGNPOST_TEXT, GoldenrodGymSign

.ObjectEvents
	db 4
	person_event SPRITE_GYM_GUY, 13, 8, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, PERSONTYPE_TEXTFP, 0, GoldenrodGymGuide, -1
	person_event SPRITE_BUENA, 9, 6, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, GoldenrodGym_Trainer_1, -1
	person_event SPRITE_BUENA, 5, 3, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 2, GoldenrodGym_Trainer_2, -1
	person_event SPRITE_WHITNEY, 1, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, GoldenrodGymLeader, -1
