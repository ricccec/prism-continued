HaywardHouse_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

EggAppraiserScript:
	clearevent EVENT_0
	faceplayer
	opentext
	checkevent EVENT_EGG_APPRAISER
	sif false, then
		writetext .introduction_text
		setevent EVENT_EGG_APPRAISER
	sendif
	writebyte GOLD_EGG
	copyvartobyte wTempNumber
	checkitem 0
	sif true, then
		scall .check_egg
		sif false
			end
		giveegg HO_OH, 1
		setevent EVENT_GOT_HOOH_EGG
		scall .got_egg
	sendif
	writebyte SILVER_EGG
	copyvartobyte wTempNumber
	checkitem 0
	sif true, then
		scall .check_egg
		sif false
			end
		giveegg LUGIA, 1
		scall .got_egg
	sendif
	checkevent EVENT_0
	sif false, then
		checkitem CRYSTAL_EGG
		sif true
			jumptext .invalid_egg_text
		checkitem RUBY_EGG
		sif true
			jumptext .invalid_egg_text
		checkitem SAPPHIRE_EGG
		sif true
			jumptext .invalid_egg_text
		checkitem EMERALD_EGG
		sif true
			jumptext .invalid_egg_text
		checkitem LUCKY_EGG
		sif true
			jumptext .invalid_egg_text
	sendif
	checkevent EVENT_GOT_HOOH_EGG
	sif false
		jumptext .come_back_text
	checkevent EVENT_GOT_LUGIA_EGG
	sif false
		jumptext .come_back_text
	jumptext .no_more_eggs_text

.check_egg
	copybytetovar wTempNumber
	itemtotext 0, 0
	copyvartobyte wCurItem
	writetext .egg_text
	checkcode VAR_PARTYCOUNT
	addvar -6
	sif false
		jumptext .no_room_in_party_text
	copybytetovar wTempNumber
	takeitem ITEM_FROM_MEM
	writebyte 1
	end

.got_egg
	writetext .got_egg_text
	playwaitsfx SFX_GET_EGG_FROM_DAYCARE_MAN
	setevent EVENT_0
	end

.introduction_text
	ctxt "Benvenuti,"
	line "benvenuti!"

	para "Sono il"
	line "Valutatore di"
	cont "Uova!"

	para "Certe uova"
	line "speciali sono in"
	para "realtà dei"
	line "#mon."

	para "Portami un uovo e"
	line "vedrò se è un"
	para "raro #mon!"
	sdone

.egg_text
	ctxt "Incredibile!"

	para "Questo <STRBF3>"
	line "è in realtà un"
	cont "Uovo di #mon!"
	sdone

.got_egg_text
	ctxt "<PLAYER> ha messo"
	line "l'Uovo in"
	cont "squadra!"
	done

.invalid_egg_text
	ctxt "Quest'uovo<...>"

	para "Speciale lo è,"
	line "per carità."

	para "Ma non è un"
	line "#mon, scusa!"
	done

.come_back_text
	ctxt "Torna se trovi"
	line "altre uova"
	cont "speciali."
	done

.no_more_eggs_text
	ctxt "Non credo che"
	line "troverai altre"

	para "uova speciali di"
	line "#mon."

	para "Vorrei poterti"
	line "aiutare ancora!"
	done

.no_room_in_party_text
	ctxt "Non hai spazio"
	line "per questo."

	para "Libera un posto"
	line "nella tua"
	cont "squadra."
	done

HaywardHouse_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 7, 2, 8, HAYWARD_CITY
	warp_def 7, 3, 8, HAYWARD_CITY

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_R_MANIAC, 3, 5, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, PERSONTYPE_SCRIPT, 0, EggAppraiserScript, -1
