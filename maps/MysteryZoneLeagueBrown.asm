MysteryZoneLeagueBrown_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 1
	dbw MAPCALLBACK_TILES, .set_blocks

.set_blocks
	checkevent EVENT_0
	sif false
		return
	changeblock 6, 12, $2C
	checkevent EVENT_1
	sif true
		changeblock 6, 4, $1
	return

MysteryZoneBrownBattle:
	setevent EVENT_FOUGHT_BROWN
	faceplayer
	checkevent EVENT_1
	sif false, then
		opentext
		writetext .before_battle_text
		winlosstext .battle_won_text, 0
		setlasttalked 255
		writecode VAR_BATTLETYPE, BATTLETYPE_NORMAL
		loadtrainer BROWN, 1
		startbattle
		reloadmapafterbattle
		playmapmusic
		closetext
		setevent EVENT_1
		changeblock 6, 4, $1
		playsound SFX_WALL_OPEN
		reloadmappart
	sendif
	jumptext .defeated_text

.before_battle_text
	ctxt "Wow!"

	para "Non vediamo molti"
	line "visitatori."

	para "Ti sembra tutto"
	line "strano?"

	para "<...><PLAYER>, giusto?"

	para "Ecco, questa è la"
	line "Lega Misteriosa."

	para "Io, con l'aiuto"
	line "di altri due"
	para "Allenatori famosi,"
	line "ho creato questa"
	cont "lega segreta."

	para "Mi chiamo Brown,"
	line "ed è un piacere"
	cont "conoscerti."

	para "Se vuoi entrare a"
	line "far parte della"
	para "nostra lega, devi"
	line "battere tutti e"
	para "tre noi in una"
	line "lotta #mon."

	para "Cominciamo!"
	sdone

.battle_won_text
	ctxt "Incredibile!"
	done

.defeated_text
	ctxt "È stato"
	line "pazzesco!"

	para "Vediamo se ce la"
	line "fai con quel che"
	cont "ti aspetta!"
	done

MysteryZoneBrownKillBridge:
	checkevent EVENT_0
	sif true
		end
	setevent EVENT_0
	refreshscreen $86
	playsound SFX_STRENGTH
	earthquake 80
	changeblock 6, 12, $2C
	reloadmappart
	closetextend

MysteryZoneLeagueBrown_MapEventHeader:: db 0, 0

.Warps: db 4
	warp_def 15, 6, 3, MYSTERY_ZONE_LEAGUE_LOBBY
	warp_def 15, 7, 3, MYSTERY_ZONE_LEAGUE_LOBBY
	warp_def 2, 6, 1, MYSTERY_ZONE_GOLD
	warp_def 2, 7, 2, MYSTERY_ZONE_GOLD

.CoordEvents: db 2
	xy_trigger 0, 11, 6, MysteryZoneBrownKillBridge
	xy_trigger 0, 11, 7, MysteryZoneBrownKillBridge

.BGEvents: db 0

.ObjectEvents: db 1
	person_event SPRITE_BROWN, 8, 6, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, MysteryZoneBrownBattle, -1
