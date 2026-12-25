AzaleaCharcoal_MapScriptHeader:
 ;trigger count
	db 0
 ;callback count
	db 0

AzaleaCharcoalNPC1:
	ctxt "La mia famiglia"
	line "fa la carbonella"
	cont "per il Market."

	para "Il nostro"
	line "Farfetch'd aiuta"
	para "tagliando alberi"
	line "nel Bosco di"
	cont "Lecci."

	para "Peccato solo che"
	line "ogni tanto provi"
	cont "a scappare."
	done

AzaleaCharcoalNPC2:
	ctxt "La frana a est"
	line "blocca i"
	cont "viaggiatori."

	para "Ma per uno come"
	line "me non è niente:"
	para "mi ci arrampico"
	line "e via!"
	done

AzaleaCharcoal_MapEventHeader:: db 0, 0

.Warps
	db 2
	warp_def $7, $2, 7, AZALEA_TOWN
	warp_def $7, $3, 7, AZALEA_TOWN

.CoordEvents
	db 0

.BGEvents
	db 0

.ObjectEvents
	db 2
	person_event SPRITE_YOUNGSTER, 2, 4, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaCharcoalNPC1, -1
	person_event SPRITE_BLACK_BELT, 3, 2, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_RED, PERSONTYPE_TEXTFP, 0, AzaleaCharcoalNPC2, -1
