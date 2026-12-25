JensLab_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

JensLabJen:
	faceplayer
	opentext
	checkevent EVENT_PROF_JEN_INTRO
	sif false, then
		setevent EVENT_PROF_JEN_INTRO
		jumptext .introduction_text
	sendif
	copybytetovar wRijonBadges
	sif !=, $ff
		jumptext .not_enough_badges_text
	checkevent EVENT_PROF_JEN_GIVEN_FERRY_TICKET
	sif true
		jumptext .after_receiving_ticket_text
	writetext .receive_ticket_text
	verbosegiveitem FERRY_TICKET, 1
	setevent EVENT_PROF_JEN_GIVEN_FERRY_TICKET
	jumptext .free_mon_text

.introduction_text
	ctxt "Ciao! Mi chiamano"
	line "Jen, sono la"
	para "stagista del"
	line "Prof. Tim."

	para "Il Prof. Tim è"
	line "via da un po' e"
	para "per ora porto"
	line "avanti io le sue"
	cont "ricerche."

	para "Oh, sei tu il"
	line "nuovo Campione"
	para "della Lega di"
	line "Rijon?"

	para "Conosco un posto"
	line "segreto per chi"
	para "ama le lotte:"
	line "l'Arcade Lotta."

	para "Se raccogli tutte"
	line "le 8 Medaglie di"
	para "Rijon, ti darò un"
	line "biglietto per"
	cont "andarci."

	para "Buona fortuna!"
	done

.not_enough_badges_text
	ctxt "Ciao!"

	para "Non hai ancora"
	line "tutte le Medaglie"
	cont "di Rijon?"

	para "Beh, non"
	line "mollare!"
	done

.receive_ticket_text
	ctxt "Fantastico!"

	para "Hai raccolto"
	line "tutte le Medaglie"
	cont "di Rijon!"

	para "Prendi questo"
	line "biglietto, va' al"
	para "porto di Castro"
	line "Valley e imbarcati"
	para "per l'Arcade"
	line "Lotta."
	sdone

.after_receiving_ticket_text
	ctxt "Ci sono sempre"
	line "nuove incredibili"
	para "scoperte da fare"
	line "sui #mon!"

	para "Un giorno spero"
	line "di essere una"
	para "professoressa in"
	line "gamba come mio"
	cont "nonno!"
	done

.free_mon_text
	ctxt "Ti lascio anche"
	line "prendere uno di"
	para "questi #mon"
	line "appena nati."

	para "Chi ha la tua"
	line "abilità saprà"
	para "crescerne uno a"
	line "dovere!"
	done

JensLabRedBall:
	scall JensLab_CheckFreeMonStatus
	sif true
		jumptext .ball_text
	writebyte CHARMANDER
	scall JensLab_ConfirmMon
	sif false
		end
	disappear 3
	opentext
	writetext .mon_text
	playwaitsfx SFX_DEX_FANFARE_80_109
	givepoke CHARMANDER, 5, NO_ITEM, 0
	setevent EVENT_PROF_JEN_PICKED_UP_FREE_POKE
	setevent EVENT_PROF_JEN_CHARMANDER
	closetextend

.ball_text
	ctxt "È una #ball"
	line "rossa!"
	done

.mon_text
	ctxt "<PLAYER> ottiene"
	line "Charmander!"
	done

JensLabBlueBall:
	scall JensLab_CheckFreeMonStatus
	sif true
		jumptext .ball_text
	writebyte SQUIRTLE
	scall JensLab_ConfirmMon
	sif false
		end
	disappear 4
	opentext
	writetext .mon_text
	playwaitsfx SFX_DEX_FANFARE_80_109
	givepoke SQUIRTLE, 5, NO_ITEM, 0
	setevent EVENT_PROF_JEN_PICKED_UP_FREE_POKE
	setevent EVENT_PROF_JEN_SQUIRTLE
	closetextend

.ball_text
	ctxt "È una #ball"
	line "blu!"
	done

.mon_text
	ctxt "<PLAYER> ottiene"
	line "Squirtle!"
	done

JensLabGreenBall:
	scall JensLab_CheckFreeMonStatus
	sif true
		jumptext .ball_text
	writebyte BULBASAUR
	scall JensLab_ConfirmMon
	sif false
		end
	disappear 5
	opentext
	writetext .mon_text
	playwaitsfx SFX_DEX_FANFARE_80_109
	givepoke BULBASAUR, 5, NO_ITEM, 0
	setevent EVENT_PROF_JEN_PICKED_UP_FREE_POKE
	setevent EVENT_PROF_JEN_BULBASAUR
	closetextend

.ball_text
	ctxt "È una #ball"
	line "verde!"
	done

.mon_text
	ctxt "<PLAYER> ottiene"
	line "Bulbasaur!"
	done

JensLab_CheckFreeMonStatus:
	; returns 0 if the free mon is available, -1 if the ticket hasn't been given away yet, or 1 if it was already picked up
	checkevent EVENT_PROF_JEN_GIVEN_FERRY_TICKET
	addvar -1
	sif true
		end
	checkevent EVENT_PROF_JEN_PICKED_UP_FREE_POKE
	end

JensLab_ConfirmMon:
	refreshscreen 0
	pokepic 0
	cry 0
	waitbutton
	closepokepic
	pokenamemem 0, 0
	opentext
	writetext .mon_text
	yesorno
	sif false
		closetextend
	checkcode VAR_PARTYCOUNT
	sif <, 6
		end
	checkcode VAR_BOXSPACE
	sif true
		end
	writebyte 0
	jumptext .no_space_text

.mon_text
	ctxt "È un <STRBF3>!"

	para "Lo vuoi?"
	done

.no_space_text
	ctxt "Libera spazio in"
	line "squadra o nel Box"
	cont "del PC!"
	done

JensLabGoldTokenCollector1:
	writehalfword EVENT_PROF_JEN_PROF_1
	jump JensLabGoldTokenCollector

JensLabGoldTokenCollector2:
	writehalfword EVENT_PROF_JEN_PROF_2
	; fallthrough

JensLabGoldTokenCollector:
	faceplayer
	opentext
	checkevent EVENT_PROF_JEN_GIVEN_FERRY_TICKET
	sif false
		jumptext .introduction_text
	checkevent EVENT_PROF_JEN_PICKED_UP_FREE_POKE
	sif false
		jumptext .pending_gift_text
	checkevent -1
	sif true
		jumptext .already_exchanged_text
	writetext .offer_text
	yesorno
	sif false
		jumptext .refused_text
	takeitem GOLD_TOKEN, 8
	sif false
		jumptext .not_enough_tokens_text
	clearevent EVENT_PROF_JEN_PICKED_UP_FREE_POKE
	setevent -1
	jumptext .pick_one_text

.introduction_text
	ctxt "Sono assistente"
	line "del Prof. Tim."

	para "Avrei un'offerta"
	line "per te, dopo che"
	para "avrai stupito Jen"
	line "laggiù."
	done

.pending_gift_text
	ctxt "Prima ritira il"
	line "tuo regalo!"
	done

.already_exchanged_text
	ctxt "Grazie mille per"
	line "i gettoni!"
	done

.offer_text
	ctxt "Sono assistente"
	line "del Prof. Tim e"
	para "collezionista di"
	line "Gettoni Oro."

	para "Se me ne dai"
	line "otto, ti lascio"
	para "uno dei #mon su"
	line "quel tavolo."

	para "Ci stai?"
	done

.refused_text
	ctxt "Come puoi dire no"
	line "a nuovi #mon?"
	done

.not_enough_tokens_text
	ctxt "Non bastano,"
	line "torna più tardi."
	done

.pick_one_text
	ctxt "Bene, ora scegline"
	line "uno dal tavolo!"
	done

JensLab_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $b, $4, 3, GRAVEL_TOWN
	warp_def $b, $5, 3, GRAVEL_TOWN

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 6
	person_event SPRITE_JEN, 2, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_PURPLE, PERSONTYPE_SCRIPT, 0, JensLabJen, -1
	person_event SPRITE_POKE_BALL, 3, 8, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, JensLabRedBall, EVENT_PROF_JEN_CHARMANDER
	person_event SPRITE_POKE_BALL, 3, 7, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_SCRIPT, 0, JensLabBlueBall, EVENT_PROF_JEN_SQUIRTLE
	person_event SPRITE_POKE_BALL, 3, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_SCRIPT, 0, JensLabGreenBall, EVENT_PROF_JEN_BULBASAUR
	person_event SPRITE_SCIENTIST, 9, 8, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, JensLabGoldTokenCollector1, -1
	person_event SPRITE_SCIENTIST, 9, 1, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_SCRIPT, 0, JensLabGoldTokenCollector2, -1
