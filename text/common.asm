SECTION "Text 1", ROMX

FarText_BetHowManyCoins::
	ctxt "Quante monete"
	line "vuoi puntare?"
	done

FarText_MonStatRose::
	ctxt "<STRBF2> di"
	line "<STRBF1> sale."
	prompt

PlayWithThreeCoinsText::
	ctxt "Giochi con tre"
	line "monete?"
	done

NotEnoughCoinsText::
	ctxt "Non hai abbastanza"
	line "monete…"
	prompt

ChooseACardText::
	ctxt "Scegli una carta."
	done

PlaceYourBetText::
	ctxt "Fai la puntata."
	done

PlayAgainText::
	ctxt "Vuoi giocare"
	line "ancora?"
	done

CardsShuffledText::
	ctxt "Le carte sono"
	line "state mischiate."
	prompt

Text_KnowsMove::
	ctxt "<STRBF1> conosce"
	line "<STRBF2>."
	prompt

TradeBadMoveFriend::
	ctxt "Il tuo amico vuole"
	line "scambiarti un"
	para "#mon con una"
	line "mossa che non"
	cont "esiste in Prism."
	prompt

TradeBadMove::
	ctxt "Non puoi scambiare"
	line "il tuo <STRBF1>"
	cont "con <STRBF2>."
	prompt

YouUsedYourLastItemText::
	ctxt "Hai esaurito"
	line "<STRBF2>."
	prompt

PutFossilInCaseText_::
	ctxt "<PLAYER> ha messo"
	line "il Fossile nel"
	cont "Fossil Case."
	done

NoRoomForFossilText_::
	ctxt "Ma il Fossil Case"
	line "è pieno<...>"
	done

NoFossilCaseText_::
	ctxt "Ma <PLAYER> non ha"
	line "il Fossil Case<...>"
	done

FruitBearingTreeText::
	ctxt "È un albero"
	line "da frutto."
	done

HeyItsFruitText::
	ctxt "Ehi! C'è"
	line "<STRBF3>!"
	done

ItsShinyApricornText::
	ctxt "Ehi! Una Ghicocca"
	line "lucente!"
	done

ObtainedFruitText::
	ctxt "Hai ottenuto"
	line "<STRBF3>!"
	done

FruitPackIsFullText::
	ctxt "Ma la Borsa è"
	line "piena…"
	done

NothingHereText::
	ctxt "Non c'è niente"
	line "qui…"
	done

Text_RecoveredSomeHP::
	ctxt "<STRBF1>"
	line "recupera @"
	deciram wCurHPAnimDeltaHP, 2, 3
	text "PS!"
	done

Text_CuredOfPoison::
	ctxt "<STRBF1>"
	line "guarisce dal"
	cont "veleno."
	done

Text_RidOfParalysis::
	ctxt "<STRBF1>"
	line "non è più"
	cont "paralizzato."
	done

Text_BurnWasHealed::
	ctxt "La scottatura di"
	line "<STRBF1>"
	cont "è guarita."
	done

Text_Defrosted::
	ctxt "<STRBF1>"
	line "si è scongelato."
	done

Text_WokeUp::
	ctxt "<STRBF1>"
	line "si è svegliato."
	done

Text_HealthReturned::
	ctxt "<STRBF1>"
	line "recupera la"
	cont "salute."
	done

Text_Revitalized::
	ctxt "<STRBF1>"
	line "si rianima."
	done

Text_GrewToLevel::
	ctxt "<STRBF1> sale"
	line "al livello @"
	deciram wCurPartyLevel, 1, 3
	text "!"
	done

Text_CameToItsSenses::
	ctxt "<STRBF1> è"
	line "tornato in sé."
	done

Text_BattleTowerSelect_IsThisOkay::
	ctxt "Va bene così?"
	done

Trade_WasSentToText::
	text_from_ram wPlayerTrademonSpeciesName
	ctxt " è stato"
	line "mandato a"
	cont "@"
	text_from_ram wOTTrademonSenderName
	text "."
	done

Trade_BidsFarewellText::
	text_from_ram wOTTrademonSenderName
	ctxt " dice"
	line "addio a"
	done

Trade_TakeGoodCareOfText::
	ctxt "Prenditi cura di"
	line "@"
Trade_SpeciesText::
	text_from_ram wOTTrademonSpeciesName
	text "."
	done

Trade_ForPlayersMon::
	text "@"
	text_from_ram wPlayerTrademonSenderName
	text " dà"
	line "@"
	text_from_ram wPlayerTrademonSpeciesName
	text ","
	done

Trade_OtherSends::
	text_from_ram wOTTrademonSenderName
	ctxt " manda"
	line "@"
	text_from_ram wOTTrademonSpeciesName
	text "."
	done

Trade_WillTradeText::
	text_from_ram wOTTrademonSenderName
	ctxt " dà"
	line "@"
	text_from_ram wOTTrademonSpeciesName
	done

Trade_ForOthersMon::
	text "a @"
	text_from_ram wPlayerTrademonSenderName
	text " per"
	line "@"
	text_from_ram wPlayerTrademonSpeciesName
	text "."
	done

MapMysteryZoneText::
	ctxt "Che strano<...>"
	para "La mappa mostra"
	line "solo disturbi."
	prompt

Text_Gained::
	ctxt "<STRBF1> ottiene"
	done

Text_ABoostedStringBuffer2ExpPoints::
	ctxt ""
	line "con bonus:"
	cont "@"
	deciram wStringBuffer2, 2, 4
	ctxt " Punti Esp.!"
	prompt

Text_StringBuffer2ExpPoints::
	text ""
	line "@"
	deciram wStringBuffer2, 2, 4
	ctxt " Punti Esp.!"
	prompt

Text_GoPkmn::
	text "Vai! "
	done

Text_DoItPkmn::
	ctxt "Forza! "
	done

Text_GoForItPkmn::
	ctxt "Dacci dentro,"
	line ""
	done

Text_YourFoesWeakGetmPkmn::
	ctxt "Nemico debole!"
	line "Sotto, "
	done

Text_BattleMonNick01::
	text "<BMON>!"
	done

Text_BattleMonNickComma::
	text "<BMON>,"
	done

Text_ThatsEnoughComeBack::
	ctxt " basta"
	line "così! Torna qui!"
	done

Text_OKComeBack::
	ctxt " OK!"
	line "Torna qui!"
	done

Text_GoodComeBack::
	ctxt " bene!"
	line "Torna qui!"
	done

Text_ComeBack::
	ctxt " torna"
	line "qui!"
	done

Text_BootedUpTM::
	ctxt "Avviata una MT."
	prompt

Text_BootedUpHM::
	ctxt "Avviata una MN."
	prompt

Text_AskTeachTM::
	ctxt "Contiene"
	line "<STRBF2>."

	para "Insegni <STRBF2>"
	line "a un #mon?"
	done

Text_NotCompatible::
	ctxt "<STRBF2> non è"
	line "compatibile con"
	cont "<STRBF1>."

	para "Non può imparare"
	line "<STRBF2>."
	prompt

_CantSurfSaxifrageText::
	ctxt "L'acqua scorre"
	line "troppo veloce per"
	cont "usare Surf!"
	done

_BadgeRequiredText::
	ctxt "Spiacente! Serve"
	line "un'altra medaglia."
	prompt

_CantUseFlyHere::
	ctxt "Non c'è nessun"
	line "posto dove volare!"
	prompt

_CantFlySaxifrage::
	ctxt "Le guardie di"
	line "Saxifrage vietano"
	cont "di volare!"
	prompt

_CantFlyUndercover::
	ctxt "Non ora! Sei in"
	line "missione!"
	prompt

_CantFlyParkChallenge::
	ctxt "Niente Volo"
	line "durante la sfida!"
	prompt

FieldMoveFailedText::
	ctxt "Non puoi usarlo"
	line "qui."
	prompt

UsedCutText::
	ctxt "<STRBF2> usa"
	line "Taglio!"
	prompt

NothingToCutText::
	ctxt "Non c'è niente da"
	line "tagliare qui."
	prompt

UseFlashText::
	ctxt "Flash illumina"
	line "tutta la zona!"
	prompt

Toss_TooImportant::
	ctxt "Troppo importante"
	line "per buttarlo via!"
	prompt

SECTION "Text 2", ROMX

ElevatorText::
	ctxt "Quale piano?"
	done

Text_RepelWoreOff::
	ctxt "L'effetto del"
	line "Repellente è"
	cont "svanito."
	done

UseAnotherRepelText::
	ctxt ""
	para "Ne usi un altro?"
	done

UseWhichRepelText::
	ctxt "Quale Repellente"
	line "vuoi usare?"
	done

Text_FoundHiddenItem::
	ctxt "<PLAYER> trova"
	line "<STRBF3>!"
	done

Text_NoSpaceForHiddenItem::
	ctxt "Ma <PLAYER> non ha"
	line "più spazio<...>"
	done

NoCoinsText::
	ctxt "Non hai monete."
	prompt

NoCoinCaseText::
	ctxt "Non hai un"
	line "Coin Case."
	prompt

NPC_ConnectCableText::
	ctxt "OK, collega il"
	line "Cavo Game Link."
	prompt

NPC_Traded::
	ctxt "<PLAYER> scambia"
	line "<MINB> con"
	cont "<STRBF2>."
	done

NPC_TradeIntro1::
	ctxt "Colleziono"
	line "#mon. Hai"
	cont "<STRBF1>?"

	para "Lo scambi con il"
	line "mio <STRBF2>?"
	done

NPC_TradeCancel1::
	ctxt "Non vuoi fare"
	line "scambi? Uff…"
	done

NPC_TradeWrong1::
	ctxt "Eh? Questo non è"
	line "<STRBF1>."
	cont "Che delusione…"
	done

NPC_TradeComplete1::
	ctxt "Evviva! Ho avuto"
	line "<STRBF1>!"
	cont "Grazie!"
	done

NPC_TradeAfter1::
	ctxt "Ciao, come sta il"
	line "mio vecchio"
	cont "<STRBF2>?"
	done

NPC_TradeIntro2::
	ctxt "Ciao, sto cercando"
	line "questo #mon."

	para "Se hai <STRBF1>,"
	line "lo scambieresti"
	para "con il mio"
	line "<STRBF2>?"
	done

NPC_TradeCancel2::
	ctxt "Non ce l'hai?"

	para "Accidenti, che"
	line "delusione<...>"
	done

NPC_TradeWrong2::
	ctxt "Non hai"
	line "<STRBF1>? Che"
	cont "peccato, allora."
	done

NPC_TradeComplete2::
	ctxt "Ottimo! Grazie!"

	para "Finalmente ho"
	line "<STRBF1>."
	done

NPC_TradeAfter2::
	ctxt "Gli scambi sono"
	line "strani<...>"

	para "Ho ancora molto"
	line "da imparare."
	done

_UsedSurfText::
	ctxt "<STRBF2> usa"
	line "Surf!"
	done

_CantSurfText::
	ctxt "Non puoi usare"
	line "Surf qui."
	prompt

_AlreadySurfingText::
	ctxt "Stai già usando"
	line "Surf."
	prompt

AskSurfText::
	ctxt "L'acqua è calma."
	line "Vuoi usare Surf?"
	done

UsedDigText::
	ctxt "<STRBF2> usa"
	line "Fossa!"
	done

UsedRopeText::
	ctxt "<PLAYER> usa la"
	line "Fune di Fuga."
	done

FailDigText::
	ctxt "Non puoi usarlo"
	line "qui."
	done

FailTeleportText::
	ctxt "Non puoi usarlo"
	line "qui."

	para ""
	done

StrengthText::
	ctxt "<STRBF1> può"
	line "spostare i massi."
	done

AskStrength::
	ctxt "Un #mon può"
	line "forse spostarlo."

	para "Vuoi usare"
	line "Forza?"
	done

AlreadyUsedStrength::
	ctxt "Ora i massi si"
	line "possono spostare!"
	done

DontMeetStrengthRequirements::
	ctxt "Un #mon può"
	line "forse spostarlo."
	done

_HeadbuttText::
	ctxt "<STRBF2> usa"
	line "Bottintesta!"
	prompt

HeadbuttFailText::
	ctxt "No. Niente…"
	done

AskHeadbutt::
	ctxt "Forse in questo"
	line "albero c'è un"
	cont "#mon."

	para "Usi Bottintesta?"
	done

RockSmashText::
	ctxt "<STRBF2> usa"
	line "Spaccaroccia!"
	prompt

FarText_BreakableRock_NoHM::
	ctxt "Forse un #mon"
	line "può romperla."
	done

FarText_BreakableRock_HasHM::
	ctxt "Questa roccia"
	line "sembra friabile."

	para "Vuoi usare"
	line "Spaccaroccia?"
	done

Fishing_Bite_Text::
	ctxt "Oh!"
	line "Abbocca!"
	prompt

Fishing_Nope_Text::
	ctxt "Nemmeno un morso!"
	prompt

Bike_CantGetOff_Text::
	ctxt "Non puoi scendere"
	line "qui!"
	sdone

Bike_GotOn_Text::
	ctxt "<PLAYER> sale"
	line "sulla <STRBF2>."
	sdone

Bike_GotOff_Text::
	ctxt "<PLAYER> scende"
	line "dalla <STRBF2>."
	sdone

AskCutText::
	ctxt "Quest'albero si"
	line "può tagliare!"

	para "Vuoi usare Taglio?"
	done

CantCutText::
	ctxt "Quest'albero si"
	line "può tagliare!"
	done

WhiteoutText::
	ctxt "<PLAYER> non ha"
	line "più #mon"
	cont "utilizzabili!"
	prompt

PaidToWinnerText::
	text "<PLAYER> paga"
	line "¥@"
	deciram hMoneyTemp, 3, 7
	ctxt " al"
	cont "vincitore…"
	done

PanickedAndDroppedText::
	ctxt "<PLAYER> nel panico"
	line "perde"
	cont "¥@"
	deciram hMoneyTemp, 3, 7
	text "…"
	done

FinishWhiteOutText::
	text ""
	para "<......> <......> <......>"
	line "<......> <......> <......>"

	para "<PLAYER> ha perso"
	line "i sensi!"
	sdone

SweetScentText::
	ctxt "<STRBF3> usa"
	line "Profumino!"
	sdone

SweetScentNothingHere::
	ctxt "Sembra che qui non"
	line "ci sia niente<...>"
	done

SacredAshText::
	ctxt "I #mon di"
	line "<PLAYER> sono"
	cont "tutti guariti!"
	done

Text_AnEGGCantHoldAnItem::
	ctxt "Un Uovo non può"
	line "tenere strumenti."
	prompt

Pack_NoItems::
	ctxt "Nessuno strumento."
	done

Pack_AskTossQty::
	ctxt "Quanti ne vuoi"
	line "buttare?"
	done

Pack_ConfirmToss::
	ctxt "Butti via @"
	deciram wItemQuantityChangeBuffer, 1, 2
	text ""
	line "<STRBF2>?"
	done

Pack_Tossed::
	ctxt "Hai buttato via"
	line "<STRBF2>."
	prompt

Text_YouDontHaveAPkmn::
	ctxt "Non hai nessun"
	line "#mon!"
	prompt

Pack_RegisteredItem::
	ctxt "Hai registrato"
	line "<STRBF2>."
	prompt

Pack_CantRegister::
	ctxt "Questo strumento"
	line "non si registra."
	prompt

Pack_MoveWhere::
	ctxt "Dove vuoi"
	line "spostarlo?"
	done

Text_YouCantUseItInABattle::
	ctxt "Non puoi usarlo"
	line "in lotta."
	prompt

Battle_UsersStatText::
	text "<USER>:"
	line "<STRBF2>"
	done

Battle_WayUpText::
	ctxt ""
	cont "sale di molto!"
	prompt

Text_RoseDrastically::
	ctxt ""
	cont "sale moltissimo!"
	prompt

Battle_RoseText::
	ctxt " sale!"
	prompt

Battle_TargetsStatText::
	text "<TARGET>:"
	line "<STRBF2>"
	done

Battle_HarshlyFellText::
	ctxt ""
	cont "scende di molto!"
	prompt

Text_SeverelyFell::
	ctxt ""
	cont "scende moltissimo!"
	prompt

Battle_FellText::
	ctxt " scende!"
	prompt

Battle_UserText::
	text "<USER>"
	done

Battle_SolarbeamText::
	ctxt ""
	line "assorbe la luce!"
	prompt

Battle_SkullBashText::
	ctxt ""
	line "abbassa la testa!"
	prompt

Battle_SkyAttackText::
	ctxt ""
	line "sta brillando!"
	prompt

Battle_FlyText::
	ctxt ""
	line "vola in alto!"
	prompt

Battle_DigText::
	ctxt ""
	line "scava una buca!"
	prompt

_ActorNameText::
	ctxt "<USER>"
	line "usa "
	done

_UsedInsteadText::
	ctxt "invece,"
	cont "@"
_MoveNameText::
	text "<STRBF2>!"
	done

Text_WasSentToBillsPC::
	ctxt "<STRBF1> va"
	line "nel PC di Bill."
	prompt

BillsPC_GottaHaveMon::
	ctxt "Serve un #mon"
	line "per chiamare!"
	prompt

BillsPC_What::
	text "Cosa?"
	done

GiveNicknameText::
	ctxt "Dai un soprannome"
	line "a <STRBF1>?"
	done

PC_TurnedOnText::
	ctxt "<PLAYER> accende"
	line "il PC."
	prompt

PC_WhatToDoText::
	ctxt "Cosa vuoi fare?"
	done

_KrissPCHowManyWithdrawText::
	ctxt "Quanti ne vuoi"
	line "ritirare?"
	done

_KrissPCWithdrewItemsText::
	ctxt "Hai ritirato @"
	deciram wItemQuantityChangeBuffer, 1, 2
	text ""
	line "<STRBF2>."
	prompt

_KrissPCNoRoomWithdrawText::
	ctxt "Non c'è spazio per"
	line "altri strumenti."
	prompt

PC_NoItemsText::
	ctxt "Niente strumenti!"
	prompt

_KrissPCHowManyDepositText::
	ctxt "Quanti ne vuoi"
	line "depositare?"
	done

_KrissPCDepositItemsText::
	ctxt "Hai depositato @"
	deciram wItemQuantityChangeBuffer, 1, 2
	text ""
	line "<STRBF2>."
	prompt

_KrissPCNoRoomDepositText::
	ctxt "Non c'è spazio per"
	line "gli strumenti."
	prompt

PC_WhichPCText::
	ctxt "Quale PC vuoi"
	line "usare?"
	done

PC_BillsPCText::
	ctxt "Attivato il PC"
	line "di Bill."

	para "Sistema Deposito"
	line "#mon aperto."
	prompt

PC_PlayerPCText::
	ctxt "Attivato il"
	line "proprio PC."

	para "Deposito Strumenti"
	line "aperto."
	prompt

_RateText::
	ctxt "<STRBF3> #mon visti"
	line "<STRBF4> #mon presi"
	done

TotalTokensText::
	ctxt "TokenTracker"
	done

FoundTokensText::
	ctxt "trovati @"
	deciram wTotalTokensCount, 1, 3
	text "/100"
	done

SlotMachine_StartText::
	ctxt "Via!"
	done

SlotMachine_NoCoins::
	ctxt "Monete"
	line "insufficienti."
	prompt

SlotMachine_OutOfCoins::
	ctxt "Uffa<...> Di nuovo"
	line "senza monete<...>"
	done

SlotMachine_PlayAgain::
	ctxt "Giochi ancora?"
	done

SlotMachine_LinedUp::
	ctxt "in fila!"
	line "Vinci <STRBF2>"
	cont "monete!"
	done

SlotMachine_Darn::
	text "Uffa!"
	done

ReceivedFossilText_::
	ctxt "<PLAYER> riceve"
	line "un Fossile!"
	done

Evolve_CongratulationsText::
	ctxt "Congratulazioni!"
	line "Il tuo <STRBF2>"
	done

Evolve_IntoText::
	ctxt ""
	para "si è evoluto in"
	line "<STRBF1>!"
	done

Evolve_Stopped::
	ctxt "Eh? <STRBF2>"
	line "ha smesso di"
	cont "evolversi!"
	prompt

Evolve_Evolving::
	ctxt "Cosa? <STRBF2>"
	line "si sta evolvendo!"
	done

ItemStorageFullText::
	ctxt "Deposito strumenti"
	line "pieno."
	prompt

HoldItem_TookText::
	ctxt "Preso <STRBF1>"
	line "da <MINB>."
	prompt

HoldItem_AskSwitch::
	ctxt "<MINB> ha già"
	line "uno strumento:"

	para "<STRBF1>."
	line "Li scambio?"
	done

HoldItem_CantBeHeldText::
	ctxt "Questo strumento"
	line "non si può tenere."
	prompt

Text_NotEnoughHP::
	ctxt "PS insufficienti!"
	prompt

Link_TooMuchTimeElapsedText::
	ctxt "È passato troppo"
	line "tempo. Riprova."
	prompt

Link_CantTradeLastMonText::
	ctxt "Se scambi quel"
	line "#mon, non"
	cont "potrai lottare."
	prompt

Link_AbnormalText::
	ctxt "Il <STRBF1> del"
	line "tuo amico sembra"
	cont "anomalo!"
	prompt

Link_AskTrade::
	ctxt "Scambi @"
	text_from_ram wd004
	ctxt ""
	line "con <STRBF1>?"
	done

_ObjectEventText::
	ctxt "Evento oggetto"
	done

_AddSignpostText::
	text "TBA."
	done

HoldItem_SwapText::
	ctxt "Preso <STRBF1>"
	line "di <MINB>:"

	para "ora tiene"
	line "<STRBF2>."
	prompt

HoldItem_MadeHold::
	ctxt "Ora <MINB>"
	line "tiene <STRBF2>."
	prompt

MonIsntHoldingAnythingText::
	ctxt "<MINB> non"
	line "tiene niente."
	prompt

ConfirmThrowAwayItemText::
	ctxt "Butti via"
	line "<STRBF2>?"
	done

ThrewAwaySingularItemText::
	ctxt "Buttato via"
	line "<STRBF2>."
	prompt

Toss_AskHowMany::
	ctxt "<STRBF2>:"
	line "quanti ne butti?"
	done

Toss_Confirm::
	ctxt "Butti via @"
	deciram wItemQuantityChangeBuffer, 1, 2
	text ""
	line "<STRBF2>?"
	done

Text_Discarded::
	ctxt "Hai buttato"
	line "<STRBF1>."
	prompt

MemoryGame_Yeah::
	ctxt " , sì!"
	done

MemoryGame_Darn::
	ctxt "Uffa!"
	done

PC_LinkClosedText::
	ctxt "…"
	line "Collegamento"
	cont "chiuso…"
	done

Text_EnemyWithdrew::
	ctxt "<ENEMY>"
	line "richiama"
	cont "<EMON>!"
	prompt

Text_EnemyUsedOn::
	ctxt "<ENEMY>"
	line "usa <MINB>"
	cont "su <EMON>!"
	prompt
