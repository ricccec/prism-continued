PrintMonTypes:
; Print one or both types of [wCurSpecies]
; on the stats screen at hl.

	push hl
	call GetBaseData
	pop hl

	push hl
	ld a, [wBaseType1]
	call PrintType_

	; Single-typed monsters really
	; have two of the same type.
	ld a, [wBaseType1]
	ld b, a
	ld a, [wBaseType2]
	cp b
	pop hl
	jr z, .hide_type_2

	ld bc, SCREEN_WIDTH
	add hl, bc
	jr PrintType_

.hide_type_2
	; Erase any type name that was here before.
	; Seems to be pointless in localized versions.
	ld a, " "
	ld bc, SCREEN_WIDTH - 3
	add hl, bc
	ld [hl], a
	inc bc
	add hl, bc
	ld bc, 5
	jp ByteFill

PrintMoveType:
; Print the type of move b at hl.

	push hl
	ld a, b
	dec a
	ld bc, MOVE_LENGTH
	ld hl, Moves
	rst AddNTimes
	ld de, wStringBuffer1
	ld a, BANK(Moves)
	call FarCopyBytes
	pop hl

	ld a, [wStringBuffer1 + MOVE_TYPE]
	push af
	push hl
	call PrintType_
	pop hl
	decoord 4, -1, 0
	add hl, de
	pop af
	add a
	ld de, .Status
	jr c, .okay
	add a
	ld de, .Physical
	jr nc, .okay
	ld de, .Special
.okay
	jp PlaceString

.Physical: db "FI@"
.Special:  db "SP@"
.Status:   db "ST@"

PrintType:
; Print type b at hl.

	ld a, b
PrintType_:
	and $1f

	push hl
	add a
	ld hl, TypeNames
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl

	jp PlaceString

GetTypeName:
; Copy the name of type [wd265] to wStringBuffer1.

	ld a, [wd265]
	and $1f
	ld hl, TypeNames
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wStringBuffer1
	ld bc, 13
	rst CopyBytes
	ret

TypeNames:
	dw .Normal
	dw .Fighting
	dw .Flying
	dw .Poison
	dw .Ground
	dw .Rock
	dw .Bird
	dw .Bug
	dw .Ghost
	dw .Steel
	dw .Fairy
	dw .Gas
	dw .Normal
	dw .Sound
	dw .Tri
	dw .Prism
	dw .Normal
	dw .Normal
	dw .Normal
	dw .CurseType
	dw .Fire
	dw .Water
	dw .Grass
	dw .Electric
	dw .Psychic
	dw .Ice
	dw .Dragon
	dw .Dark

.Normal:    db "Normale@"
.Fighting:  db "Lotta@"
.Flying:    db "Volante@"
.Poison:    db "Veleno@"
.CurseType: db "???@"
.Fire:      db "Fuoco@"
.Water:     db "Acqua@"
.Grass:     db "Erba@"
.Electric:  db "Elettro@"
.Psychic:   db "Psico@"
.Ice:       db "Ghiaccio@"
.Ground:    db "Terra@"
.Rock:      db "Roccia@"
.Bird:      db "Uccello@"
.Bug:       db "Coleot.@"
.Ghost:     db "Spettro@"
.Steel:     db "Acciaio@"
.Dragon:    db "Drago@"
.Dark:      db "Buio@"
.Gas:       db "Gas@"
.Sound:     db "Suono@"
.Tri:       db "Tri@"
.Prism:     db "Prism@"
.Fairy:     db "Folletto@"
