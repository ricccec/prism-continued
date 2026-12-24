ToreniaGym_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

ToreniaGymStatue:
	checkflag ENGINE_MIDNIGHTBADGE
	sif false
		jumpstd gymstatue1
	trainertotext 4, 1, 1
	jumpstd gymstatue2

ToreniaGymLeader:
	faceplayer
	checkevent EVENT_HAUNTED_FOREST_GENGAR
	sif false
		jumptext .not_accepting_challenges_text
	checkflag ENGINE_MIDNIGHTBADGE
	sif true
		jumptext .already_defeated_text
	opentext
	writetext .before_battle_text
	winlosstext .battle_won_text, 0
	loadtrainer EDISON, 1
	startbattle
	reloadmapafterbattle
	opentext
	writetext .got_badge_text
	playwaitsfx SFX_TCG2_DIDDLY_5
	special RestartMapMusic
	writetext .before_giving_TM_text
	givetm TM_DARK_PULSE + RECEIVED_TM
	setflag ENGINE_MIDNIGHTBADGE
	jumptext .after_giving_TM_text

.not_accepting_challenges_text
	ctxt "AHHH!"

	para "Chi sei<...>?"

	para "<...>"

	para "Ah, già, è vero."

	para "Sono un"
	line "Capopalestra, e"
	para "questa è una"
	line "Palestra."

	para "Immagino tu sia"
	line "qui per la mia"
	cont "Medaglia."

	para "Beh, la verità"
	line "è che<...>"

	para "Non accetto sfide"
	line "in Palestra da 3"
	cont "anni interi."

	para "Una volta"
	line "sognavo<...>"

	para "Ora non più, e la"
	line "cosa mi deprime"
	cont "terribilmente."

	para "Vivevo tante"
	line "avventure coi"
	cont "miei #mon."

	para "I vasti prati"
	line "verdi della mia"
	para "giovinezza stanno"
	line "svanendo dalla"
	cont "mia mente<...>"

	para "Erano quei sogni"
	line "a spingermi ad"
	cont "andare avanti."

	para "Ma ora<...>"

	para "Nessuna voglia di"
	line "fare niente<...>"

	para "Perciò, finché"
	line "non tornerò a"
	para "sognare, niente"
	line "Medaglia per te."
	done

.before_battle_text
	ctxt "Ehilà!"

	para "Mi sono appena"
	line "svegliato da un"
	para "sogno piacevole"
	line "come non mai."

	para "<...>"

	para "Cosa? Un Gengar"
	line "di Botan City"
	para "stava divorando i"
	line "miei dolci sogni?"

	para "<...>"

	para "Ah, e il"
	line "sacrificio è"
	cont "stato tuo."

	para "Che gentilezza."

	para "Beh, non siamo in"
	line "un anime, quindi"
	para "non posso darti"
	line "la Medaglia e"
	cont "basta."

	para "Dovrai comunque"
	line "dimostrarmi"
	cont "quanto vali."
	sdone

.battle_won_text
	ctxt "Meraviglioso!"
	done

.got_badge_text
	ctxt "<PLAYER> ottiene"
	line "la Medaglia Notte!"
	done

.before_giving_TM_text
	ctxt "Non mi servirà"
	line "più nemmeno"
	cont "questa MT!"
	sdone

.after_giving_TM_text
	ctxt "MT51 è"
	line "Neropulsar!"

	para "È un potente"
	line "attacco buio: può"
	para "far tentennare il"
	line "nemico!"
	done

.already_defeated_text
	ctxt "Grazie per avermi"
	line "permesso di"
	cont "sognare di nuovo."
	done

ToreniaGym_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def 17, 10, 2, TORENIA_CITY
	warp_def 17, 11, 2, TORENIA_CITY

.CoordEvents
	db 0

.BGEvents
	db 2
	signpost 15, 9, SIGNPOST_READ, ToreniaGymStatue
	signpost 15, 12, SIGNPOST_READ, ToreniaGymStatue

.ObjectEvents
	db 1
	person_event SPRITE_EDISON, 12, 10, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, PERSONTYPE_SCRIPT, 0, ToreniaGymLeader, -1
