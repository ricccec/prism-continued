MagikarpCavernsEnd_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

MagikarpCavernsEndNPC:
	faceplayer
	opentext
	writetext .text
	setevent EVENT_MAGIKARP_TEST
	restorecustchar
	clearflag ENGINE_POKEMON_MODE
	clearflag ENGINE_CUSTOM_PLAYER_SPRITE
	warp LAUREL_CITY, 34, 12
	closetextend

.text
	ctxt "C'è qualcosa di"
	line "diverso in te,"
	cont "ora<...>"

	para "Sembri aver"
	line "maturato un gran"
	para "rispetto per le"
	line "fatiche dei"
	para "#mon, come i"
	line "nativi di Naljo."

	para "Chi è arrivato qui"
	line "da altre terre"
	para "usa i #mon come"
	line "semplici arnesi!"

	para "Dovresti parlare"
	line "con l'ultimo"
	para "discendente del"
	line "<``>Messaggero<''>,"
	cont "sul Percorso 80."

	para "Condividete la"
	line "stessa visione"
	para "della vita coi"
	line "#mon."

	para "Ben fatto!"

	para "Ti do il permesso"
	line "di andare a sud"
	para "del Bosco"
	line "Laurel."
	sdone

MagikarpCavernsEnd_MapEventHeader:: db 0, 0

.Warps
	db 1
	dummy_warp 9, 2

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 1
	person_event SPRITE_ELDER, 7, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_YELLOW, PERSONTYPE_SCRIPT, 0, MagikarpCavernsEndNPC, -1
