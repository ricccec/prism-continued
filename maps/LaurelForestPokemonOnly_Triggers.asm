LaurelForestPokemonOnly_Pikachu_BerriesArentOutsideForest:
	switch 0

LaurelForestPokemonOnly_Butterfree_NoWayBabyWanderedOutsideForest:
	switch 2

LaurelForestPokemonOnly_Caterpie_MommyIsntOutsideForest:
	switch 4

LaurelForestPokemonOnly_Pikachu_BerriesArentInLab:
	switch 1

LaurelForestPokemonOnly_Butterfree_NoWayBabyWanderedInsideLab:
	switch 3

LaurelForestPokemonOnly_Caterpie_MommyIsntInLab:
	switch 5
	sendif

	pushvar
	loadarray .PreventPlayerLeaveArray, 4
	readarray 0
	cry 0
	readarray 1
	setlasttalked -1
	popvar
	callasm .is_odd
	pushvar
	sif true, then
		readarray 1
		moveperson LAST_TALKED, 54, 6
	selse
		readarray 1
		moveperson LAST_TALKED, 5, 55
	sendif
	appear LAST_TALKED
	faceplayer
	faceperson PLAYER, LAST_TALKED
	readarrayhalfword 2
	showtext -1
	disappear LAST_TALKED
	popvar
	sif true, then
		applymovement PLAYER, .PlayerStepsBackDown
	selse
		applymovement PLAYER, .PlayerStepsBackRight
	sendif
	end
.is_odd
	ldh a, [hScriptVar]
	and 1
	ldh [hScriptVar], a
	ret

MACRO entry
	db \1, \2
	dw \3
	db \1, \2
	dw \4
ENDM
.PreventPlayerLeaveArray
	entry PIKACHU, 9, .pikachu_not_outside_forest_text, .pikachu_not_in_lab_text
	entry BUTTERFREE, 4, .butterfree_not_outside_forest_text, .butterfree_not_in_lab_text
	entry CATERPIE, 6, .caterpie_not_outside_forest_text, .caterpie_not_in_lab_text
PURGE entry

.PlayerStepsBackRight
	step_right
	step_end

.PlayerStepsBackDown
	step_down
	step_end

.pikachu_not_outside_forest_text
	ctxt "Ehi, non serve"
	line "cercare bacche"
	para "fuori dalla"
	line "foresta."

	para "Di sicuro qui ci"
	line "sono bacche"
	para "squisite che"
	line "aspettano solo di"
	cont "essere scoperte!"
	sdone

.butterfree_not_outside_forest_text
	ctxt "Oh, qui non serve"
	line "controllare."

	para "Conosco bene il"
	line "mio piccolo: non"
	para "proverebbe mai a"
	line "lasciare la"
	cont "foresta."
	sdone

.caterpie_not_outside_forest_text
	ctxt "La mamma non può"
	line "essere qui oltre!"

	para "Abbiamo sempre"
	line "vissuto in questa"
	para "foresta, senza"
	line "mai uscirne."

	para "So che è da"
	line "qualche altra"
	cont "parte!"
	sdone

.pikachu_not_in_lab_text
	ctxt "Ehi, non ci"
	line "saranno bacche in"
	cont "un posto di umani."

	para "Cerchiamo da"
	line "un'altra parte."
	sdone

.butterfree_not_in_lab_text
	ctxt "Non penserai che"
	line "sia qui dentro<...>?"

	para "No, ho sempre"
	line "detto al mio"
	para "piccolo di non"
	line "entrare mai dove"
	cont "ci sono umani."

	para "Allontaniamoci"
	line "da qui."
	sdone

.caterpie_not_in_lab_text
	ctxt "La mamma non può"
	line "essere qui!"

	para "Mi ha sempre"
	line "detto di stare"
	para "lontano dal posto"
	line "degli umani!"

	para "Continuiamo a"
	line "cercare"
	cont "altrove!"
	sdone
