BattleText::

WildPokemonAppearedText::
	ctxt "Un <EMON>"
	line "selvatico appare!"
	prompt

HookedPokemonAttackedText::
	ctxt "<EMON>"
	line "preso all'amo"
	cont "attacca!"
	prompt

PokemonFellFromTreeText::
	ctxt "<EMON> cade"
	line "dall'albero!"
	prompt

WantsToBattleText::
	ctxt "<ENEMY>"
	line "vuole lottare!"
	prompt

BattleText_WildFled::
	ctxt "<EMON>"
	line "selvatico fugge!"
	prompt

BattleText_EnemyFled::
	ctxt "<EMON> nemico"
	line "fugge!"
	prompt

HurtByPoisonText::
	ctxt "Il veleno ferisce"
	line "<USER>!"
	prompt

PoisonHealText::
	ctxt "<USER>"
	line "si cura con"
	cont "Fondotossina!"
	prompt

HurtByBurnText::
	ctxt "<USER>"
	line "soffre per la"
	cont "scottatura!"
	prompt

LeechSeedSapsText::
	ctxt "Parassiseme drena"
	line "<USER>!"
	prompt

LiquidOozeHurtsText::
	ctxt "Parassiseme drena"
	line "la Melma di"
	cont "<USER>!"
	prompt

HasANightmareText::
	ctxt "<USER>"
	line "è preda di un"
	cont "Incubo!"
	prompt

HurtByCurseText::
	ctxt "<USER>"
	line "soffre per la"
	cont "Maledizione!"
	prompt

SandstormHitsText::
	ctxt "La tempesta di"
	line "sabbia colpisce"
	cont "<USER>!"
	prompt

HailHitsText::
	ctxt "La grandine"
	line "colpisce"
	cont "<USER>!"
	prompt

PerishCountText::
	ctxt "Conto di"
	line "<USER>: @"
	deciram wd265, 1, 1
	text "!"
	prompt

FinalChanceText::
	ctxt "<USER>:"
	line "turni rimasti: @"
	deciram wd265, 1, 1
	start_asm
	ld hl, .text
	ld a, [wd265]
	dec a
	ret nz
	inc hl
	ret
.text
	text "!" ;do not compress!
	prompt

BattleText_TargetRecoveredWithItem::
	ctxt "<TARGET>"
	line "si cura con"
	cont "<STRBF1>."
	prompt

BattleText_UserItemLetItMoveFirst::
	ctxt "<USER>"
	line "agisce prima"
	cont "grazie a"
	cont "<STRBF1>."
	prompt

BattleText_UserRecoveredPPUsing::
	ctxt "<USER>"
	line "recupera PP con"
	cont "<STRBF1>."
	prompt

BattleText_TargetWasHitByFutureSight::
	ctxt "<TARGET>"
	line "è colpito da"
	cont "Divinazione!"
	prompt

BattleText_SafeguardFaded::
	ctxt "La Salvaguardia"
	line "di <USER>"
	cont "svanisce!"
	prompt

BattleText_PkmnLightScreenFell::
	ctxt "Schermoluce dei"
	line "#mon di"
	cont "<STRBF1>"
	cont "svanisce!"
	prompt

BattleText_PkmnReflectFaded::
	ctxt "Riflesso dei"
	line "#mon di"
	cont "<STRBF1>"
	cont "svanisce!"
	prompt

BattleText_RainContinuesToFall::
	ctxt "La pioggia"
	line "continua a cadere."
	prompt

BattleText_TheSunlightIsStrong::
	ctxt "La luce del sole"
	line "è intensa."
	prompt

BattleText_TheSandstormRages::
	ctxt "La tempesta di"
	line "sabbia infuria."
	prompt

BattleText_HailContinuesToFall::
	ctxt "La grandine"
	line "continua a cadere."
	prompt

BattleText_TheRainStopped::
	ctxt "Ha smesso di"
	line "piovere."
	prompt

BattleText_TheSunlightFaded::
	ctxt "La luce del sole"
	line "svanisce."
	prompt

BattleText_TheSandstormSubsided::
	ctxt "La tempesta di"
	line "sabbia si placa."
	prompt

BattleText_TheHailStopped::
	ctxt "La grandine"
	line "è cessata."
	prompt


BattleText_WildPkmnFainted::
	ctxt "<EMON>"
	line "selvatico è"
	cont "esausto!"
	prompt

BattleText_EnemyPkmnFainted::
	ctxt "<EMON> nemico"
	line "è esausto!"
	prompt

GotMoneyForWinningText::
	text "<PLAYER>: ¥@"
	deciram wBattleReward, 3, 6
	ctxt ""
	line "per la vittoria!"
	prompt

BattleText_EnemyWasDefeated::
	ctxt "Hai battuto"
	line "<ENEMY>!"
	prompt

TiedAgainstText::
	ctxt "Pareggio contro"
	line "<ENEMY>!"
	prompt

SentSomeToBankText::
	text "<PLAYER>: ¥@"
	deciram wBattleReward, 3, 6
	ctxt ""
	line "per la vittoria!"
	para "Una parte va in"
	line "banca!"
	prompt

SentHalfToBankText::
	ctxt "Metà va in banca!"
	prompt

SentAllToBankText::
	ctxt "Tutto va in banca!"
	prompt

BattleText_PkmnFainted::
	ctxt "<BMON>"
	line "è esausto!"
	prompt

BattleText_UseNextMon::
	ctxt "Usare il prossimo"
	line "#mon?"
	done

LostAgainstText::
	ctxt "Hai perso contro"
	line "<ENEMY>!"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerChangePkmn::
	ctxt "<ENEMY>"
	line "sta per usare"
	cont "<EMON>."

	para "Vuoi cambiare"
	line "#mon?"
	done

BattleText_EnemySentOut::
	ctxt "<ENEMY>"
	line "manda in campo"
	cont "<EMON>!"
	done

BattleText_TheresNoWillToBattle::
	ctxt "Non c'è voglia di"
	line "lottare!"
	prompt

BattleText_AnEGGCantBattle::
	ctxt "Un uovo non può"
	line "lottare!"
	prompt

BattleText_TheresNoEscapeFromTrainerBattle::
	ctxt "No! Non si fugge"
	line "da una lotta fra"
	cont "Allenatori!"
	prompt

BattleText_GotAwaySafely::
	ctxt "Scampato pericolo!"
	prompt

BattleText_UserFledUsingItsStringBuffer1::
	ctxt "<USER>"
	line "fugge grazie a"
	cont "<STRBF1>!"
	prompt

BattleText_CantEscape::
	ctxt "Fuga impossibile!"
	prompt

BattleText_UserHurtBySpikes::
	ctxt "<USER>"
	line "soffre per le"
	cont "Punte!"
	prompt

RecoveredUsingText::
	ctxt "<TARGET>"
	line "si cura con"
	cont "<STRBF1>!"
	prompt

RecoveredUsingText2::
	ctxt "<TARGET>"
	line "si cura con"
	cont "<STRBF1>!"
	prompt

BattleText_BattleCantFightEagulou::
	ctxt "Vietato lottare"
	line "a Eagulou Park!"
	prompt

BattleText_UsersStringBuffer1Activated::
	ctxt "<USER>:"
	line "<STRBF1>"
	cont "si attiva!"
	prompt

BattleText_ItemsCantBeUsedHere::
	ctxt "Qui non si possono"
	line "usare strumenti."
	prompt

BattleText_PkmnIsAlreadyOut::
	ctxt "<BMON>"
	line "è già in campo."
	prompt

BattleText_PkmnCantBeRecalled::
	ctxt "<BMON>"
	line "non può rientrare!"
	prompt

BattleText_TheresNoPPLeftForThisMove::
	ctxt "Niente PP per"
	line "questa mossa!"
	prompt

BattleText_TheMoveIsDisabled::
	ctxt "La mossa è"
	line "inibita!"
	prompt

BattleText_PkmnHasNoMovesLeft::
	ctxt "<BMON>"
	line "non ha più mosse!"
	done

BattleText_TargetsEncoreEnded::
	ctxt "<TARGET>:"
	line "Ripeti termina!"
	prompt

BattleText_StringBuffer1GrewToLevel::
	ctxt "<STRBF1> sale al"
	line "livello @"
	deciram wCurPartyLevel, 1, 3
	text "!"
	done

FastAsleepText::
	ctxt "<USER>"
	line "sta dormendo!"
	prompt

WokeUpText::
	ctxt "<USER>"
	line "si sveglia!"
	prompt

WokeUpWithEarlyBirdText::
	ctxt "<USER>"
	line "si sveglia con"
	cont "Sveglialampo!"
	prompt

AllWokeUpText::
	ctxt "Tutti i #mon"
	line "dormienti si"
	cont "svegliano!"
	prompt

FrozenSolidText::
	ctxt "<USER>"
	line "è congelato!"
	prompt

FlinchedText::
	ctxt "<USER>"
	line "tentenna!"
	prompt

MustRechargeText::
	ctxt "<USER>"
	line "deve ricaricarsi!"
	prompt

DisabledNoMoreText::
	ctxt "<USER>"
	line "non è più inibito!"
	prompt

IsConfusedText::
	ctxt "<USER>"
	line "è confuso!"
	prompt

IsFatiguedText::
	ctxt "<USER>"
	line "è confuso per la"
	cont "stanchezza!"
	prompt

HurtItselfText::
	ctxt "Si ferisce nella"
	line "confusione!"
	prompt

ConfusedNoMoreText::
	ctxt "<USER>"
	line "non è più confuso!"
	prompt

AllConfusedNoMoreText::
	ctxt "Nessun #mon è"
	line "più confuso!"
	prompt

BecameConfusedText::
	ctxt "<TARGET>"
	line "è confuso!"
	prompt

BattleText_ItemHealedConfusion::
	ctxt "<STRBF1> cura"
	line "la confusione di"
	cont "<TARGET>."
	prompt

AlreadyConfusedText::
	ctxt "<TARGET>"
	line "è già confuso!"
	prompt

BattleText_UsersHurtByStringBuffer1::
	ctxt "<USER>"
	line "soffre per"
	cont "<STRBF1>!"
	prompt

BattleText_UserWasReleasedFromStringBuffer1::
	ctxt "<USER>"
	line "è libero da"
	cont "<STRBF1>!"
	prompt

UsedBindText::
	ctxt "<USER>"
	line "usa Legatutto su"
	cont "<TARGET>!"
	prompt

WasTrappedText::
	ctxt "<TARGET>"
	line "è intrappolato!"
	prompt

WrappedByText::
	ctxt "<TARGET>"
	line "è avvolto da"
	cont "<USER>!"
	prompt

HungOnText::
	ctxt "<TARGET>"
	line "resiste grazie a"
	cont "<STRBF1>!"
	prompt

EnduredText::
	ctxt "<TARGET>"
	line "resiste al colpo!"
	prompt

InLoveWithText::
	ctxt "<USER>"
	line "è innamorato di"
	cont "<TARGET>!"
	prompt

InfatuationText::
	ctxt "L'amore blocca"
	line "<USER>!"
	prompt

AllCameToSensesText::
	ctxt "Tutti i #mon"
	line "tornano in sé!"
	prompt

DisabledMoveText::
	ctxt "<USER>:"
	line "<STRBF1>"
	cont "è inibita!"
	prompt

LoafingAroundText::
	ctxt "<USER>"
	line "sta oziando."
	prompt

BeganToNapText::
	ctxt "<BMON>"
	line "fa un pisolino!"
	prompt

WontObeyText::
	ctxt "<BMON>"
	line "non obbedisce!"
	prompt

TurnedAwayText::
	ctxt "<BMON>"
	line "guarda altrove!"
	prompt

IgnoredOrdersText::
	ctxt "<BMON>"
	line "ignora gli ordini!"
	prompt

IgnoredSleepingText::
	ctxt "<BMON>"
	line "ignora gli ordini"
	cont "<...> dorme!"
	prompt

NoPPLeftText::
	ctxt "Ma non ci sono PP"
	line "per la mossa!"
	prompt

HasNoPPLeftText::
	ctxt "<USER>"
	line "non ha PP per"
	cont "<STRBF2>!"
	prompt

WentToSleepText::
	ctxt "<USER>"
	line "si addormenta!"
	done

RestedText::
	ctxt "<USER>"
	line "dorme e recupera"
	cont "la salute!"
	done

RegainedHealthText::
	ctxt "<USER>"
	line "recupera salute!"
	prompt

AttackMissedText::
	ctxt "L'attacco di"
	line "<USER>"
	cont "è mancato!"
	prompt

CrashedText::
	ctxt "<USER>"
	line "continua e si"
	cont "schianta!"
	prompt

UnaffectedText::
	ctxt "Nessun effetto su"
	line "<TARGET>!"
	prompt

DoesntAffectText::
	ctxt "Non ha effetto su"
	line "<TARGET>!"
	prompt

CriticalHitText::
	ctxt "Brutto colpo!"
	prompt

SuperEffectiveText::
	ctxt "È superefficace!"
	prompt

NotVeryEffectiveText::
	ctxt "Non è molto"
	line "efficace<...>"
	prompt

TookDownWithItText::
	ctxt "<TARGET>"
	line "trascina con sé"
	para "<USER>!"
	prompt

RageBuildingText::
	ctxt "<USER>:"
	line "la sua Ira cresce!"
	prompt

GotAnEncoreText::
	ctxt "<TARGET>"
	line "deve ripetere la"
	cont "mossa!"
	prompt

SharedPainText::
	ctxt "Il dolore è"
	line "condiviso!"
	prompt

TookAimText::
	ctxt "<USER>"
	line "prende la mira!"
	prompt

DestinyBondEffectText::
	ctxt "<USER>"
	line "vuole portare con"
	cont "sé l'avversario!"
	prompt

SpiteEffectText::
	ctxt "<TARGET>:"
	line "<STRBF1>"
	cont "ridotta di @"
	deciram wd265, 1, 1
	text "!"
	prompt

BellChimedText::
	ctxt "Suona una campana!"
	prompt

FellAsleepText::
	ctxt "<TARGET>"
	line "si addormenta!"
	prompt

AbilitySleepText::
	ctxt "<USER>:"
	line "<STRBF1>"
	para "addormenta"
	line "<TARGET>!"
	prompt

AlreadyAsleepText::
	ctxt "<TARGET>"
	line "sta già dormendo!"
	prompt

WasPoisonedText::
	ctxt "<TARGET>"
	line "è avvelenato!"
	prompt

AbilityPoisonText::
	ctxt "<TARGET>"
	line "è avvelenato da"
	cont "<STRBF1>!"
	prompt

BadlyPoisonedText::
	ctxt "<TARGET>"
	line "è iperavvelenato!"
	prompt

AlreadyPoisonedText::
	ctxt "<TARGET>"
	line "è già avvelenato!"
	prompt

SuckedHealthText::
	ctxt "Assorbe energia a"
	line "<TARGET>!"
	prompt

DreamEatenText::
	ctxt "Il sogno di"
	line "<TARGET>"
	cont "è divorato!"
	prompt

WasBurnedText::
	ctxt "<TARGET>"
	line "è scottato!"
	prompt

AbilityBurnedText::
	ctxt "<USER>:"
	line "<STRBF1>"
	para "scotta"
	line "<TARGET>!"
	prompt

DefrostedOpponentText::
	ctxt "<TARGET>"
	line "è scongelato!"
	prompt

MagmaArmorThawText::
	ctxt "<USER>"
	line "si scongela con"
	cont "Magmascudo!"
	prompt

AlreadyBurnedText::
	ctxt "<TARGET>"
	line "è già scottato!"
	prompt

WasFrozenText::
	ctxt "<TARGET>"
	line "è congelato!"
	prompt

WontRiseAnymoreText::
	ctxt "<USER>:"
	line "<STRBF2>"
	cont "non sale più!"
	prompt

WontDropAnymoreText::
	ctxt "<TARGET>:"
	line "<STRBF2>"
	cont "non scende più!"
	prompt

FledFromBattleText::
	ctxt "<USER>"
	line "fugge dalla lotta!"
	prompt

FledInFearText::
	ctxt "<TARGET>"
	line "fugge impaurito!"
	prompt

BlownAwayText::
	ctxt "<TARGET>"
	line "è spazzato via!"
	prompt

PlayerHitTimesText::
	ctxt "Colpito @"
	deciram wPlayerDamageTaken, 1, 1
	ctxt " volte!"
	prompt

EnemyHitTimesText::
	ctxt "Colpito @"
	deciram wEnemyDamageTaken, 1, 1
	ctxt " volte!"
	prompt

MistText::
	ctxt "<USER>"
	line "si avvolge nella"
	cont "Nebbia!"
	prompt

ProtectedByMistText::
	ctxt "<TARGET>"
	line "è protetto dalla"
	cont "Nebbia."
	prompt

GettingPumpedText::
	ctxt "<USER>"
	line "è su di giri!"
	prompt

RecoilText::
	ctxt "<USER>"
	line "subisce il"
	cont "contraccolpo!"
	prompt

MadeSubstituteText::
	ctxt "<USER>"
	line "crea un Sostituto!"
	prompt

HasSubstituteText::
	ctxt "<USER>"
	line "ha un Sostituto!"
	prompt

TooWeakSubText::
	ctxt "Troppo debole per"
	line "un Sostituto!"
	prompt

SubTookDamageText::
	ctxt "Il Sostituto para"
	line "il colpo per"
	cont "<TARGET>!"
	prompt

SubFadedText::
	ctxt "Il Sostituto di"
	line "<TARGET>"
	cont "svanisce!"
	prompt

WasSeededText::
	ctxt "<TARGET>"
	line "è infestato!"
	prompt

EndNightmaresLeechSeedText::
	ctxt "Incubi e semi"
	line "sono eliminati!"
	prompt

EvadedText::
	ctxt "<TARGET>"
	line "evita l'attacco!"
	prompt

WasDisabledText::
	ctxt "<TARGET>:"
	line "<STRBF1>"
	cont "è inibita!"
	prompt

EndWallsText::
	ctxt "Tutte le barriere"
	line "svaniscono!"
	prompt

TransformedTypeText::
	ctxt "<USER>"
	line "diventa di tipo"
	cont "<STRBF1>!"
	prompt

EliminatedStatsText::
	ctxt "Tutte le modifiche"
	line "alle statistiche"
	cont "sono annullate!"
	prompt

TransformedText::
	ctxt "<USER>"
	line "si trasforma in"
	cont "<STRBF1>!"
	prompt

LightScreenEffectText::
	ctxt "<USER>:"
	line "la Dif.Sp. sale!"
	prompt

ReflectEffectText::
	ctxt "<USER>:"
	line "la Difesa sale!"
	prompt

NothingHappenedText::
	ctxt "Ma non è successo"
	line "niente."
	prompt

ButItFailedText::
	ctxt "Ma ha fallito!"
	prompt

ItFailedText::
	ctxt "Ha fallito!"
	prompt

DidntAffect1Text::
	ctxt "Non ha effetto su"
	line "<TARGET>!"
	prompt

HPIsFullText::
	ctxt "<USER>:"
	line "PS al massimo!"
	prompt

DraggedOutText::
	ctxt "<USER>"
	line "è trascinato in"
	cont "campo!"
	prompt

ParalyzedText::
	ctxt "<TARGET>"
	line "è paralizzato!"
	cont "Forse non"
	cont "attaccherà!"
	prompt

PrzAbilityText::
	ctxt "<USER>:"
	line "<STRBF1>"
	para "paralizza"
	line "<TARGET>!"
	para "Forse non"
	line "attaccherà!"
	prompt

FullyParalyzedText::
	ctxt "<USER>"
	line "è paralizzato!"
	cont "Non può muoversi!"
	prompt

AlreadyParalyzedText::
	ctxt "<TARGET>"
	line "è già paralizzato!"
	prompt

IsGuardingText::
	ctxt "<USER>"
	line "si protegge!"
	prompt

ProtectedByText::
	ctxt "<TARGET>"
	line "è protetto da"
	cont "<STRBF1>!"
	prompt

MirrorMoveFailedText::
	ctxt "Speculmossa"
	next "fallisce!"
	prompt

StoleText::
	ctxt "<USER>"
	line "ruba al nemico"
	cont "<STRBF1>!"
	prompt

CantEscapeNowText::
	ctxt "<TARGET>"
	line "ora non può"
	cont "fuggire!"
	prompt

StartedNightmareText::
	ctxt "<TARGET>"
	line "inizia ad avere"
	cont "un incubo!"
	prompt

WasDefrostedText::
	ctxt "<USER>"
	line "è scongelato!"
	prompt

PutACurseText::
	ctxt "<USER>"
	line "taglia i suoi PS e"

	para "maledice"
	line "<TARGET>!"
	prompt

ProtectedItselfText::
	ctxt "<USER>"
	line "si è protetto!"
	prompt

ProtectingItselfText::
	ctxt "<TARGET>"
	line "si protegge!"
	done

SpikesText::
	ctxt "Punte sparse"
	line "intorno a"
	cont "<TARGET>!"
	prompt

IdentifiedText::
	ctxt "<USER>"
	line "identifica"
	cont "<TARGET>!"
	prompt

StartPerishText::
	ctxt "Entrambi i #mon"
	line "saranno esausti"
	cont "in 3 turni!"
	prompt

SandstormBrewedText::
	ctxt "Si scatena una"
	line "tempesta di"
	cont "sabbia!"
	prompt

StartedToHailText::
	ctxt "Inizia a"
	line "grandinare!"
	prompt

BracedItselfText::
	ctxt "<USER>"
	line "si prepara"
	cont "all'impatto!"
	prompt

FellInLoveText::
	ctxt "<TARGET>"
	line "si innamora!"
	prompt

CuteCharmText::
	ctxt "<USER>:"
	line "<STRBF1>"
	para "fa innamorare"
	line "<TARGET>!"
	prompt

CoveredByVeilText::
	ctxt "<USER>"
	line "è avvolto da un"
	cont "velo!"
	prompt

SafeguardProtectText::
	ctxt "<TARGET>"
	line "è protetto da"
	cont "Salvaguardia!"
	prompt

MagnitudeText::
	ctxt "Magnitudo @"
	deciram wd265, 1, 1
	text "!"
	prompt

ReleasedByText::
	ctxt "<USER>"
	line "è liberato da"
	cont "<TARGET>!"
	prompt

ShedLeechSeedText::
	ctxt "<USER>"
	line "si libera di"
	cont "Parassiseme!"
	prompt

BlewSpikesText::
	ctxt "<USER>"
	line "spazza via le"
	cont "Punte!"
	prompt

DownpourText::
	ctxt "Inizia un"
	line "acquazzone!"
	prompt

SunGotBrightText::
	ctxt "La luce del sole"
	line "si intensifica!"
	prompt

BellyDrumText::
	ctxt "<USER>"
	line "sacrifica PS e"
	cont "porta l'Attacco"
	cont "al massimo!"
	prompt

CopiedStatsText::
	ctxt "<USER>"
	line "copia le modifiche"

	para "statistiche di"
	line "<TARGET>!"
	prompt

ForesawAttackText::
	ctxt "<USER>"
	line "prevede un"
	cont "attacco!"
	prompt

IgnoredOrders2Text::
	ctxt "<USER>"
	line "ignora gli ordini!"
	prompt

BattleText_LinkErrorBattleCanceled::
	ctxt "Errore di"
	line "collegamento…"

	para "La lotta è stata"
	line "annullata…"
	prompt

StartFinalChanceText::
	ctxt "<USER>"
	line "gioca la sua"
	cont "Final Chance!"
	prompt

FinalChanceHealedText::
	ctxt "<USER>"
	line "si cura del tutto!"
	prompt

LavaPoolText::
	ctxt "La lava circonda"
	line "<TARGET>!"
	prompt

BattleText_UserBurnedByLavaPool::
	ctxt "<USER>"
	line "è scottato da"
	cont "Lava Pool!"
	prompt

UserBecameTypeText::
	ctxt "<USER>"
	line "ora è di tipo"
	cont "<STRBF1>!"
	prompt

TargetBecameTypeText::
	ctxt "<TARGET>"
	line "ora è di tipo"
	cont "<STRBF1>!"
	prompt

UserBecameTypePartialText::
	ctxt "<USER>"
	line "è in parte di"
	cont "tipo <STRBF1>!"
	prompt

TargetBecameTypePartialText::
	ctxt "<TARGET>"
	line "è in parte di"
	cont "tipo <STRBF1>!"
	prompt

PrismSprayText::
	ctxt "Diventa di tipo"
	line "<STRBF1>!"
	prompt

HealedWithShellBellText::
	ctxt "<USER>"
	line "recupera PS con"
	cont "Conchinella!"
	prompt

NaturePowerText::
	ctxt "Naturforza si"
	line "trasforma in"
	cont "<STRBF1>!"
	prompt

LiquidOozeText::
	ctxt "È ferito dalla"
	line "Melma di"
	cont "<TARGET>!"
	prompt

AbilityPreventsStatDownsText::
	ctxt "<TARGET>:"
	line "<STRBF1>"
	cont "impedisce il calo"
	cont "di <STRBF2>!"
	prompt

DroughtText::
	ctxt "<USER>:"
	line "Siccità rende"
	cont "intensa la luce"
	cont "del sole!"
	prompt

DrizzleText::
	ctxt "<USER>:"
	line "Piovischio causa"
	cont "un acquazzone!"
	prompt

SandStreamText::
	ctxt "<USER>:"
	line "Sabbiafiume causa"
	cont "una tempesta di"
	cont "sabbia!"
	prompt

SnowWarningText::
	ctxt "<USER>:"
	line "Scendineve causa"
	cont "una grandinata!"
	prompt

PressureText::
	ctxt "<USER>"
	line "esercita la sua"
	cont "Pressione!"
	prompt

AbilityStatDropText::
	ctxt "<USER>:"
	line "<STRBF1>"
	para "riduce"
	line "<STRBF2>"
	cont "del nemico!"
	prompt

AbilityStatUpText::
	ctxt "<USER>:"
	line "<STRBF1>"
	para "aumenta"
	line "<STRBF2>!"
	prompt

TraceText::
	ctxt "<USER>"
	line "copia"
	para "<STRBF1> di"
	line "<TARGET>!"
	prompt

ShedSkinText::
	ctxt "<USER>"
	line "si cura con Muta!"
	prompt

AbilityCantSleepText::
	ctxt "<TARGET>:"
	line "<STRBF1>"
	para "previene il sonno!"
	prompt

InnerFocusText::
	ctxt "<USER>"
	line "non tentenna"
	para "grazie a"
	line "Fuocodentro!"
	prompt

IceBodyText::
	ctxt "<USER>"
	line "si cura con"
	cont "Corpogelo!"
	prompt

FlashFireText::
	ctxt "<TARGET>:"
	line "Fuocardore"
	para "potenzia le mosse"
	line "di tipo Fuoco!"
	prompt

BreaksTheMoldText::
	ctxt "<USER>"
	line "infrange gli"
	cont "schemi!"
	prompt

FriskText::
	ctxt "<USER>"
	line "fruga il nemico e"

	para "trova"
	line "<STRBF1>!"
	prompt

AbilityHurtText::
	ctxt "<USER>"
	line "è ferito da"
	cont "<STRBF1>!"
	prompt

AbilityRestoreHPText::
	ctxt "<USER>:"
	line "<STRBF1>"
	cont "ripristina i PS!"
	prompt

AirLockText::
	ctxt "Gli effetti del"
	line "meteo svaniscono!"
	prompt

BattleText_ForfeitChallenge::
	ctxt "Vuoi arrenderti e"
	line "terminare la"
	cont "sfida?"
	done

BattleText_NoSwitchFinalChance::
	ctxt "Niente cambi"
	line "durante la"
	cont "Final Chance!"
	prompt

AbilityMakesMovesMissText::
	ctxt "<TARGET>"
	line "elude le mosse"
	para "di tipo <STRBF2>"
	line "con <STRBF1>!"
	prompt

MonPickedUpPickupItem::
	ctxt "<STRBF2>"
	line "raccoglie"
	cont "<STRBF1>!"
	prompt

PowerHerbText::
	ctxt "<TARGET>"
	line "si carica subito"
	para "grazie a"
	line "<STRBF1>!"
	prompt
