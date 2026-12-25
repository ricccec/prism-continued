SilkTunnelB3F_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

SilkTunnelB3F_Trainer_1:
	trainer EVENT_SILK_TUNNEL_B3F_TRAINER_1, HIKER, 10, .before_battle_text, .battle_won_text

	ctxt "Geodi e Geodude,"
	line "eh?"
	done

.before_battle_text
	ctxt "Ehilà!"

	para "Mi piace"
	line "collezionare"
	cont "rocce, anche"
	cont "queste!"
	done

.battle_won_text
	ctxt "Maledizione."
	done

SilkTunnelB3F_Trainer_2:
	trainer EVENT_SILK_TUNNEL_B3F_TRAINER_2, HIKER, 11, .before_battle_text, .battle_won_text

	ctxt "Quanto costano"
	line "quelle scarpe?"

	para "L'economia da voi"
	line "dev'essere fuori"
	cont "controllo."
	done

.before_battle_text
	ctxt "Che belle scarpe."

	para "Da fuoristrada,"
	line "vero?"
	done

.battle_won_text
	text "Argh!"
	done

SilkTunnelB3F_Trainer_3:
	trainer EVENT_SILK_TUNNEL_B3F_TRAINER_3, PICNICKER, 6, .before_battle_text, .battle_won_text

	ctxt "Se ignori gli"
	line "Zubat e compagnia,"
	para "questo tunnel è"
	line "perfetto per"
	cont "rilassarsi."
	done

.before_battle_text
	ctxt "Dammi pure della"
	line "strana, ma trovo"
	para "questo posto"
	line "rilassante."
	done

.battle_won_text
	ctxt "Quasi sempre!"
	done

SilkTunnelB3F_MapEventHeader:
	;filler
	db 0, 0

	;warps
	db 3
	warp_def $21, $1b, 1, SILK_TUNNEL_B4F
	warp_def $3, $1b, 7, SILK_TUNNEL_B2F
	warp_def $b, $17, 2, SILK_TUNNEL_B2F

	;xy triggers
	db 0

	;signposts
	db 0

	;people-events
	db 5
	person_event SPRITE_HIKER, 16, 37, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 5, SilkTunnelB3F_Trainer_1, -1
	person_event SPRITE_HIKER, 17, 9, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_BLUE, PERSONTYPE_GENERICTRAINER, 4, SilkTunnelB3F_Trainer_2, -1
	person_event SPRITE_PICNICKER, 26, 16, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, PERSONTYPE_GENERICTRAINER, 2, SilkTunnelB3F_Trainer_3, -1
	person_event SPRITE_POKE_BALL, 21, 22, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, MAX_ETHER, EVENT_SILK_TUNNEL_B3F_ITEM_MAX_ETHER
	person_event SPRITE_POKE_BALL, 12, 6, SPRITEMOVEDATA_ITEM_TREE, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_ITEMBALL, 1, PROTECTOR, EVENT_SILK_TUNNEL_B3F_ITEM_PROTECTOR
