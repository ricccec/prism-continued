FarawayIslandOutside_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

FarawayIslandOutsideSign:
	ctxt "La scritta è"
	line "sbiadita, come se"
	para "risalisse a molto"
	line "tempo fa<...>"

	para "<...>"

	para "<...>bre, giorno 6."
	line "Se mai un umano<...>"
	para "metterà piede"
	line "qui<...> che sia"
	para "una persona di"
	line "buon cuo<...>"

	para "<...>con questa"
	line "speranza, io par<...>"

	para "<...> <...>"
	line "<...>ji"
	done

FarawayIslandOutside_MapEventHeader:
	;filler
	db 0,0

	;warps
	db 2
	warp_def 35, 10, 7, ROUTE_86_UNDERGROUND_PATH
	warp_def 9, 22, 1, FARAWAY_ISLAND_INSIDE

	;xy triggers
	db 0

	;signposts
	db 1
	signpost 35,  5, SIGNPOST_TEXT, FarawayIslandOutsideSign

	;people-events
	db 0
