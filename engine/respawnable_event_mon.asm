; Input:
;   hScriptVar: any one of RESPAWNABLE_MON_<mon>
;
; Output:
;   a: 1 if the mon has been caught, 0 otherwise
CheckRespawnableMonCaughtFromScript::
	ldh a, [hScriptVar]
	ld c, a
	ld b, CHECK_FLAG
	call DoRespawnableEventMonFlagAction
	ld a, 0
	ret z
	inc a
	ret

; Makes the mon encounterable again, unless it has been caught.
;
; Input:
;   hScriptVar: any one of RESPAWNABLE_MON_<mon>
;
; Clobbers: a, bc, de, hl
RespawnMonFromScript::
; Check already captured
	ldh a, [hScriptVar]
	ld c, a
	ld b, CHECK_FLAG
	call DoRespawnableEventMonFlagAction
	ret nz
; Respawn roaming Varaneous
	ldh a, [hScriptVar]
	cp RESPAWNABLE_MON_VARANEOUS
	jp nz, .has_sprite
	jpba InitRoamVaraneous
.has_sprite
; Respawn non-roaming mons
	ld c, a
	ld b, 0
	dec c
	ld hl, MonHiddenEventFlags
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ld b, RESET_FLAG
	predef_jump EventFlagAction
	
; Input:
;   b: RESET_FLAG, SET_FLAG or CHECK_FLAG
;   c: any one of RESPAWNABLE_MON_<mon>
;
; Output (CHECK_FLAG only):
;   z: set if the flag is clear, reset if it's set
DoRespawnableEventMonFlagAction:
	ld a, b
	ld b, 0
	dec c
	ld hl, CaughtEventFlags
	add hl, bc
	add hl, bc
	ld b, a
	ld a, [hli]
	ld d, [hl]
	ld e, a
	predef_jump EventFlagAction

CaughtEventFlags:
	dw EVENT_CAUGHT_PHANCERO
	dw EVENT_CAUGHT_ARTICUNO
	dw EVENT_CAUGHT_ZAPDOS
	dw EVENT_CAUGHT_MOLTRES
	dw EVENT_CAUGHT_FAMBACO
	dw EVENT_CAUGHT_LIBABEEL
	dw EVENT_CAUGHT_RAIWATO
	dw EVENT_CAUGHT_VARANEOUS
	dw EVENT_CAUGHT_MEW
assert (@ - CaughtEventFlags) / 2 == NUM_RESPAWNABLE_MONS - 1

MonHiddenEventFlags:
	dw EVENT_PHANCERO
	dw EVENT_ARTICUNO_HIDDEN
	dw EVENT_ZAPDOS_HIDDEN
	dw EVENT_MOLTRES_HIDDEN
	dw EVENT_FAMBACO_HIDDEN
	dw EVENT_LIBABEEL_HIDDEN
	dw EVENT_RAIWATO_HIDDEN
	dw -1				; Varaneous
	dw EVENT_MEW_HIDDEN
assert (@ - MonHiddenEventFlags) / 2 == NUM_RESPAWNABLE_MONS - 1