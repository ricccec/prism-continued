UpdateItemDescription::
	ld a, [wMenuSelection]
	ld [wCurSpecies], a
	call SpeechTextBox
	ld a, [wMenuSelection]
	cp -1
	ret z
	decoord 1, 14
	; fallthrough

PrintItemDescription:
; Print the description for item [wCurSpecies] at de.

	ld a, [wCurSpecies]
	push de
	ld hl, ItemDescriptions
	ld a, [wCurSpecies]
	dec a
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop hl
	jp PlaceText

ItemDescriptions:
	dw MasterballDesc
	dw UltraballDesc
	dw BrightpowderDesc
	dw GreatballDesc
	dw PokeballDesc
	dw CoalDesc
	dw BicycleDesc
	dw MoonStoneDesc
	dw AntidoteDesc
	dw BurnHealDesc
	dw IceHealDesc
	dw AwakeningDesc
	dw ParlyzHealDesc
	dw FullRestoreDesc
	dw MaxPotionDesc
	dw HyperPotionDesc
	dw SuperPotionDesc
	dw PotionDesc
	dw EscapeRopeDesc
	dw RepelDesc
	dw MaxElixirDesc
	dw FireStoneDesc
	dw ThunderStoneDesc
	dw WaterStoneDesc
	dw PoisonGuardDesc
	dw HPUpDesc
	dw ProteinDesc
	dw IronDesc
	dw CarbosDesc
	dw LuckyPunchDesc
	dw CalciumDesc
	dw RareCandyDesc
	dw XAccuracyDesc
	dw LeafStoneDesc
	dw MetalPowderDesc
	dw NuggetDesc
	dw PokeDollDesc
	dw FullHealDesc
	dw ReviveDesc
	dw MaxReviveDesc
	dw GuardSpecDesc
	dw SuperRepelDesc
	dw MaxRepelDesc
	dw DireHitDesc
	dw BurnGuardDesc
	dw FreshWaterDesc
	dw SodaPopDesc
	dw LemonadeDesc
	dw XAttackDesc
	dw FreezeGuardDesc
	dw XDefendDesc
	dw XSpeedDesc
	dw XSpAtkDesc
	dw CoinCaseDesc
	dw ItemfinderDesc
	dw HeartScaleDesc
	dw ExpShareDesc
	dw OldRodDesc
	dw GoodRodDesc
	dw SilverLeafDesc
	dw SuperRodDesc
	dw PPUpDesc
	dw EtherDesc
	dw MaxEtherDesc
	dw ElixirDesc
	dw CageCardDesc
	dw RijonPassDesc
	dw FerryTicketDesc
	dw CageCardDesc
	dw CageCardDesc
	dw CageCardDesc
	dw MoomooMilkDesc
	dw QuickClawDesc
	dw PechaBerryDesc
	dw GoldLeafDesc
	dw SoftSandDesc
	dw SharpBeakDesc
	dw CheriBerryDesc
	dw AspearBerryDesc
	dw RawstBerryDesc
	dw PoisonBarbDesc
	dw KingsRockDesc
	dw PersimBerryDesc
	dw ChestoBerryDesc
	dw RedApricornDesc
	dw TinyMushroomDesc
	dw BigMushroomDesc
	dw SilverPowderDesc
	dw BluApricornDesc
	dw SleepGuardDesc
	dw AmuletCoinDesc
	dw YlwApricornDesc
	dw GrnApricornDesc
	dw CleanseTagDesc
	dw MysticWaterDesc
	dw TwistedSpoonDesc
	dw WhtApricornDesc
	dw BlackbeltDesc
	dw BlkApricornDesc
	dw PrzGuardDesc
	dw PnkApricornDesc
	dw BlackGlassesDesc
	dw SlowpokeTailDesc
	dw PinkBowDesc
	dw StickDesc
	dw SmokeballDesc
	dw NeverMeltIceDesc
	dw MagnetDesc
	dw LumBerryDesc
	dw PearlDesc
	dw BigPearlDesc
	dw EverStoneDesc
	dw SpellTagDesc
	dw SilverEggDesc
	dw CrystalEggDesc
	dw RubyEggDesc
	dw MiracleSeedDesc
	dw GoldEggDesc
	dw FocusBandDesc
	dw ConfuseGuardDesc
	dw EnergyPowderDesc
	dw EnergyRootDesc
	dw HealPowderDesc
	dw RevivalHerbDesc
	dw HardStoneDesc
	dw LuckyEggDesc
	dw EmeraldEggDesc
	dw PrismKeyDesc
	dw RedOrbDesc
	dw GreenOrbDesc
	dw StardustDesc
	dw StarPieceDesc
	dw MansionKeyDesc
	dw BlueOrbDesc
	dw SapphireEggDesc
	dw CuroShardDesc
	dw BedroomKeyDesc
	dw CharcoalDesc
	dw BerryJuiceDesc
	dw ScopeLensDesc
	dw MegaphoneDesc
	dw CigaretteDesc
	dw MetalCoatDesc
	dw DragonFangDesc
	dw CageCardDesc
	dw LeftoversDesc
	dw CageCardDesc
	dw EagulouBallDesc
	dw GiantRockDesc
	dw LeppaBerryDesc
	dw DragonScaleDesc
	dw BerserkGeneDesc
	dw BlueFluteDesc
	dw XSpDefDesc
	dw CageKeyDesc
	dw SacredAshDesc
	dw ReaperClothDesc
	dw GoldTokenDesc
	dw OreCaseDesc
	dw DiveballDesc
	dw FastballDesc
	dw SmelterDesc
	dw LightballDesc
	dw FriendballDesc
	dw EvioliteDesc
	dw MachoBraceDesc
	dw BurntBerryDesc
	dw HyperShareDesc
	dw SunStoneDesc
	dw SilkScarfDesc
	dw DynamiteDesc
	dw UpGradeDesc
	dw OranBerryDesc
	dw SitrusBerryDesc
	dw DawnStoneDesc
	dw GoldDustDesc
	dw ParkballDesc
	dw IronPickaxeDesc
	dw ShinyStoneDesc
	dw BrickPieceDesc
	dw RedFluteDesc
	dw YellowFluteDesc
	dw BlackFluteDesc
	dw WhiteFluteDesc
	dw GreenFluteDesc
	dw OrangeFluteDesc
	dw SootSackDesc
	dw PurpleFluteDesc
	dw ShopTicketDesc
	dw MiningPickDesc
	dw TMCaseDesc
	dw SafeGogglesDesc
	dw RedJewelDesc
	dw BlueJewelDesc
	dw BrownJewelDesc
	dw WhiteJewelDesc
	dw PrismJewelDesc
	dw BigNuggetDesc
	dw HeatRockDesc
	dw DampRockDesc
	dw SmoothRockDesc
	dw IcyRockDesc
	dw LightClayDesc
	dw ShellBellDesc
	dw KegofBeerDesc
	dw FireRingDesc
	dw GrassRingDesc
	dw WaterRingDesc
	dw ThunderRingDesc
	dw ShinyRingDesc
	dw DawnRingDesc
	dw DuskRingDesc
	dw MoonRingDesc
	dw DuskStoneDesc
	dw ExpertBeltDesc
	dw TradeStoneDesc
	dw ShinyBallDesc
	dw OreDesc
	dw BurgerDesc
	dw MuscleBandDesc
	dw FriesDesc
	dw FossilCaseDesc
	dw SilkDesc
	dw MagmarizerDesc
	dw ElectirizerDesc
	dw PrismScaleDesc
	dw DubiousDiscDesc
	dw RazorClawDesc
	dw RazorFangDesc
	dw ProtectorDesc
	dw OrngApricornDesc
	dw CyanApricornDesc
	dw GreyApricornDesc
	dw PrplApricornDesc
	dw ShnyApricornDesc
	dw WiseGlassesDesc
	dw MysteryTcktDesc
	dw OrphanCardDesc
	dw QRScannerDesc
	dw GasMaskDesc
	dw FakeIDDesc
	dw FluffyCoatDesc
	dw RoofCardDesc
	dw LabCardDesc
	dw GrappleHookDesc
	dw QuickBallDesc
	dw DuskBallDesc
	dw RepeatBallDesc
	dw TimerBallDesc
	dw MagnetPassDesc
	dw TimeMachineDesc
	dw TokenTrackerDesc
	dw PowerHerbDesc
	dw UnusedItemDesc
	dw UnusedItemDesc
	dw UnusedItemDesc

MasterballDesc:
	ctxt "La Ball migliore."
	next "Non sbaglia mai."
	done

UltraballDesc:
	ctxt "Ball con un alto"
	next "tasso di riuscita."
	done

BrightpowderDesc:
	ctxt "Cala la precisione"
	next "del nemico. (Ten.)"
	done

GreatballDesc:
	ctxt "Ball dal discreto"
	next "tasso di riuscita."
	done

PokeballDesc:
	ctxt "Strumento per"
	next "catturare #mon."
	done

AntidoteDesc:
	ctxt "Cura i #mon"
	next "avvelenati."
	done

BurnHealDesc:
	ctxt "Cura i #mon"
	next "scottati."
	done

IceHealDesc:
	ctxt "Cura i #mon"
	next "congelati."
	done

AwakeningDesc:
	ctxt "Sveglia i #mon"
	next "addormentati."
	done

ParlyzHealDesc:
	ctxt "Cura i #mon"
	next "paralizzati."
	done

FullRestoreDesc:
	ctxt "Cura tutti i PS e"
	next "ogni problema."
	done

MaxPotionDesc:
	ctxt "Ripristina tutti"
	next "i PS del #mon."
	done

HyperPotionDesc:
	ctxt "Restituisce 200 PS"
	next "a un #mon."
	done

SuperPotionDesc:
	ctxt "Restituisce 50 PS"
	next "a un #mon."
	done

PotionDesc:
	ctxt "Restituisce 20 PS"
	next "a un #mon."
	done

EscapeRopeDesc:
	ctxt "Per fuggire dalle"
	next "grotte, ecc."
	done

RepelDesc:
	ctxt "Respinge i #mon"
	next "deboli. 100 passi."
	done

MaxElixirDesc:
	ctxt "Ripristina tutti i"
	next "PP di un #mon."
	done

HPUpDesc:
	ctxt "Aumenta i PS di"
	next "un #mon."
	done

ProteinDesc:
	ctxt "Aumenta l'Attacco"
	next "di un #mon."
	done

IronDesc:
	ctxt "Aumenta la Difesa"
	next "di un #mon."
	done

CarbosDesc:
	ctxt "Alza la Velocità"
	next "di un #mon."
	done

LuckyPunchDesc:
	ctxt "Aumenta i brutti"
	next "colpi di Chansey."
	done

CalciumDesc:
	ctxt "Alza le Speciali"
	next "di un #mon."
	done

RareCandyDesc:
	ctxt "Alza di 1 livello"
	next "un #mon."
	done

XAccuracyDesc:
	ctxt "Alza la precisio-"
	next "ne. (1 lotta)"
	done

MetalPowderDesc:
	ctxt "Alza la Difesa di"
	next "Ditto. (Tenuto)"
	done

NuggetDesc:
	ctxt "Pepita d'oro puro."
	next "Vale molto."
	done

PokeDollDesc:
	ctxt "Per fuggire da un"
	next "#mon selvatico."
	done

FullHealDesc:
	ctxt "Elimina tutti i"
	next "problemi di stato."
	done

ReviveDesc:
	ctxt "Rianima un #mon"
	next "con metà PS."
	done

MaxReviveDesc:
	ctxt "Rianima un #mon"
	next "con tutti i PS."
	done

GuardSpecDesc:
	ctxt "Evita i cali di"
	next "stat. (1 lotta)"
	done

SuperRepelDesc:
	ctxt "Respinge i #mon"
	next "deboli. 200 passi."
	done

MaxRepelDesc:
	ctxt "Respinge i #mon"
	next "deboli. 300 passi."
	done

DireHitDesc:
	ctxt "Più brutti colpi."
	next "(1 lotta)"
	done

FreshWaterDesc:
	ctxt "Restituisce 50 PS"
	next "a un #mon."
	done

SodaPopDesc:
	ctxt "Restituisce 60 PS"
	next "a un #mon."
	done

LemonadeDesc:
	ctxt "Restituisce 80 PS"
	next "a un #mon."
	done

XAttackDesc:
	ctxt "Alza l'Attacco."
	next "(1 lotta)"
	done

XDefendDesc:
	ctxt "Alza la Difesa."
	next "(1 lotta)"
	done

XSpeedDesc:
	ctxt "Alza la Velocità."
	next "(1 lotta)"
	done

XSpAtkDesc:
	ctxt "Alza l'Att. Spec."
	next "(1 lotta)"
	done

XSpDefDesc:
	ctxt "Alza la Dif. Spec."
	next "(1 lotta)"
	done

CoinCaseDesc:
	ctxt "Contiene fino a"
	next "9.999 monete."
	done

ExpShareDesc:
	ctxt "Condivide i Punti"
	next "Esp. (Tenuto)"
	done

OldRodDesc:
	ctxt "Per pescare"
	next "#mon in acqua."
	done

GoodRodDesc:
	ctxt "Un buon amo per"
	next "pescare #mon."
	done

SilverLeafDesc:
	ctxt "Una strana foglia"
	next "color argento."
	done

SuperRodDesc:
	ctxt "L'amo migliore per"
	next "pescare #mon."
	done

PPUpDesc:
	ctxt "Aumenta i PP max"
	next "di una mossa."
	done

EtherDesc:
	ctxt "Restituisce 10 PP"
	next "a una mossa."
	done

MaxEtherDesc:
	ctxt "Ripristina i PP"
	next "di una mossa."
	done

ElixirDesc:
	ctxt "Restituisce 10 PP"
	next "a tutte le mosse."
	done

MagnetPassDesc:
	ctxt "Un pass per il"
	next "Magnetotreno."
	done

MoomooMilkDesc:
	ctxt "Restituisce 100 PS"
	next "a un #mon."
	done

QuickClawDesc:
	ctxt "Può far agire per"
	next "primi. (Tenuto)"
	done

PechaBerryDesc:
	ctxt "Cura da sé il"
	next "veleno. (Tenuto)"
	done

GoldLeafDesc:
	ctxt "Una strana foglia"
	next "color oro."
	done

SoftSandDesc:
	ctxt "Potenzia le mosse"
	next "Terra. (Tenuto)"
	done

SharpBeakDesc:
	ctxt "Potenzia le mosse"
	next "Volante. (Tenuto)"
	done

CheriBerryDesc:
	ctxt "Cura da sé la"
	next "paralisi. (Tenuto)"
	done

AspearBerryDesc:
	ctxt "Cura da sé il con-"
	next "gelamento. (Ten.)"
	done

RawstBerryDesc:
	ctxt "Cura da sé la"
	next "scottatura. (Ten.)"
	done

PoisonBarbDesc:
	ctxt "Potenzia le mosse"
	next "Veleno. (Tenuto)"
	done

KingsRockDesc:
	ctxt "A volte il nemico"
	next "tentenna. (Tenuto)"
	done

PersimBerryDesc:
	ctxt "Cura da sé la con-"
	next "fusione. (Tenuto)"
	done

ChestoBerryDesc:
	ctxt "Sveglia da sé dal"
	next "sonno. (Tenuto)"
	done

RedApricornDesc:
	ctxt "Ghicocca rossa."
	done

TinyMushroomDesc:
	ctxt "Un fungo comune."
	next "Vale poco."
	done

BigMushroomDesc:
	ctxt "Un fungo raro."
	next "Vale molto."
	done

SilverPowderDesc:
	ctxt "Potenzia le mosse"
	next "Coleottero. (Ten.)"
	done

BluApricornDesc:
	ctxt "Ghicocca blu."
	done

AmuletCoinDesc:
	ctxt "Raddoppia i premi"
	next "in soldi. (Tenuto)"
	done

YlwApricornDesc:
	ctxt "Ghicocca gialla."
	done

GrnApricornDesc:
	ctxt "Ghicocca verde."
	done

CleanseTagDesc:
	ctxt "Respinge i #mon"
	next "selvatici. (Ten.)"
	done

MysticWaterDesc:
	ctxt "Potenzia le mosse"
	next "Acqua. (Tenuto)"
	done

TwistedSpoonDesc:
	ctxt "Potenzia le mosse"
	next "Psico. (Tenuto)"
	done

WhtApricornDesc:
	ctxt "Ghicocca bianca."
	done

BlackbeltDesc:
	ctxt "Potenzia le mosse"
	next "Lotta. (Tenuto)"
	done

BlkApricornDesc:
	ctxt "Ghicocca nera."
	done

PnkApricornDesc:
	ctxt "Ghicocca rosa."
	done

BlackGlassesDesc:
	ctxt "Potenzia le mosse"
	next "Buio. (Tenuto)"
	done

SlowpokeTailDesc:
	ctxt "Molto gustosa."
	next "Vale molto."
	done

PinkBowDesc:
	ctxt "Potenzia le mosse"
	next "Folletto. (Tenuto)"
	done

StickDesc:
	ctxt "Un comune bastone."
	next "Vale poco."
	done

SmokeballDesc:
	ctxt "Fuga certa dai"
	next "#mon. (Tenuto)"
	done

NeverMeltIceDesc:
	ctxt "Potenzia le mosse"
	next "Ghiaccio. (Tenuto)"
	done

MagnetDesc:
	ctxt "Potenzia le mosse"
	next "Elettro. (Tenuto)"
	done

LumBerryDesc:
	ctxt "Cura tutti i pro-"
	next "blemi. (Tenuto)"
	done

PearlDesc:
	ctxt "Una bella perla."
	next "Vale poco."
	done

BigPearlDesc:
	ctxt "Una grande perla."
	next "Vale molto."
	done

EverStoneDesc:
	ctxt "Impedisce l'evolu-"
	next "zione. (Tenuto)"
	done

SpellTagDesc:
	ctxt "Potenzia le mosse"
	next "Spettro. (Tenuto)"
	done

MiracleSeedDesc:
	ctxt "Potenzia le mosse"
	next "Erba. (Tenuto)"
	done

FocusBandDesc:
	ctxt "Può evitare il KO."
	next "(Tenuto)"
	done

EnergyPowderDesc:
	ctxt "Restituisce 50 PS."
	next "Amara."
	done

EnergyRootDesc:
	ctxt "Restituisce 200"
	next "PS. Amara."
	done

HealPowderDesc:
	ctxt "Cura ogni problema"
	next "di stato. Amara."
	done

RevivalHerbDesc:
	ctxt "Rianima i #mon"
	next "esausti. Amara."
	done

HardStoneDesc:
	ctxt "Potenzia le mosse"
	next "Roccia. (Tenuto)"
	done

LuckyEggDesc:
	ctxt "Fa guadagnare più"
	next "Punti Esp. (Ten.)"
	done

StardustDesc:
	ctxt "Sabbia rossa molto"
	next "bella. Vale molto."
	done

StarPieceDesc:
	ctxt "Gemma rossa. Vale"
	next "moltissimo."
	done

CharcoalDesc:
	ctxt "Potenzia le mosse"
	next "Fuoco. (Tenuto)"
	done

BerryJuiceDesc:
	ctxt "Restituisce 20 PS"
	next "a un #mon."
	done

ScopeLensDesc:
	ctxt "Più brutti colpi."
	next "(Tenuto)"
	done

MetalCoatDesc:
	ctxt "Potenzia le mosse"
	next "Acciaio. (Tenuto)"
	done

DragonFangDesc:
	ctxt "Potenzia le mosse"
	next "Drago. (Tenuto)"
	done

LeftoversDesc:
	ctxt "Recupera PS in"
	next "lotta. (Tenuto)"
	done

LeppaBerryDesc:
	ctxt "Recupera da sé i"
	next "PP. (Tenuto)"
	done

DragonScaleDesc:
	ctxt "Un raro strumento"
	next "di tipo Drago."
	done

BerserkGeneDesc:
	ctxt "Alza l'Attacco ma"
	next "confonde."
	done

SacredAshDesc:
	ctxt "Rianima del tutto"
	next "i #mon esausti."
	done

ReaperClothDesc:
	ctxt "Un panno intriso"
	next "di aura spiritica."
	done

DiveballDesc:
	ctxt "Ball per #mon"
	next "acquatici."
	done

FastballDesc:
	ctxt "Ball per catturare"
	next "#mon veloci."
	done

LightballDesc:
	ctxt "Strana sfera elet-"
	next "trica. (Tenuto)"
	done

FriendballDesc:
	ctxt "Ball che rende i"
	next "#mon amici."
	done

IronPickaxeDesc:
	ctxt "Piccone ricarica-"
	next "bile per scavare."
	done

MachoBraceDesc:
	ctxt "Più crescita, meno"
	next "Velocità. (Tenuto)"
	done

HyperShareDesc:
	ctxt "1/3 di Esp. a ogni"
	next "<PK><MN>, ma niente ¥."
	done

EvioliteDesc:
	ctxt "Alza le difese se"
	next "non è evoluto."
	done

SilkScarfDesc:
	ctxt "Potenzia le mosse"
	next "Normale. (Tenuto)"
	done

UpGradeDesc:
	ctxt "Misteriosa scatola"
	next "della Silph SpA."
	done

OranBerryDesc:
	ctxt "Recupera da sé"
	next "10 PS. (Tenuto)"
	done

SitrusBerryDesc:
	ctxt "Recupera da sé"
	next "1/4 PS. (Tenuto)"
	done

ParkballDesc:
	ctxt "La Ball del Parco"
	next "Provinciale."
	done

BrickPieceDesc:
	ctxt "Un raro frammento"
	next "di mattonella."
	done

UnusedItemDesc:
	text "b&"
	done

CoalDesc:
	ctxt "Una roccia nera"
	next "combustibile."
	done

BicycleDesc:
	ctxt "Bici pieghevole"
	next "per andare veloce."
	done

OreDesc:
	ctxt "Può contenere un"
	next "metallo prezioso."
	done

BurgerDesc:
	ctxt "Restituisce 80 PS"
	next "a un #mon."
	done

FriesDesc:
	ctxt "Restituisce 30 PS"
	next "a un #mon."
	done

MuscleBandDesc:
	ctxt "Potenzia le mosse"
	next "fisiche. (Tenuto)"
	done

ItemfinderDesc:
	ctxt "Rileva strumenti"
	next "nascosti intorno."
	done

HeartScaleDesc:
	ctxt "Una bella squama a"
	next "forma di cuore."
	done

RijonPassDesc:
	ctxt "Dà accesso alla"
	next "regione di Rijon."
	done

FossilCaseDesc:
	ctxt "Comoda custodia"
	next "per i fossili."
	done

GoldEggDesc:
SilverEggDesc:
CrystalEggDesc:
RubyEggDesc:
SapphireEggDesc:
EmeraldEggDesc:
	ctxt "Un uovo misterioso"
	next "e molto lucente."
	done

PrismKeyDesc:
	ctxt "Chiave trasparente"
	next "iridescente."
	done

RedOrbDesc:
	ctxt "Sfera rossa lucen-"
	next "te, da Hoenn."
	done

BlueOrbDesc:
	ctxt "Sfera blu lucente,"
	next "da Hoenn."
	done

GreenOrbDesc:
	ctxt "Sfera verde lucen-"
	next "te, da Hoenn."
	done

SilkDesc:
	ctxt "Fibra resistente"
	next "fatta da Caterpie."
	done

MansionKeyDesc:
	ctxt "Apre la porta del"
	next "Maniero Infestato."
	done

BedroomKeyDesc:
	ctxt "Apre la camera del"
	next "Maniero Infestato."
	done

CuroShardDesc:
	ctxt "Purifica la mente"
	next "dei #mon."
	done

MegaphoneDesc:
	ctxt "Potenzia le mosse"
	next "Suono. (Tenuto)"
	done

CigaretteDesc:
	ctxt "Potenzia le mosse"
	next "Gas. (Tenuto)"
	done

GiantRockDesc:
	ctxt "Così grande da"
	next "chiudere un fosso."
	done

RedFluteDesc:
	ctxt "Cura i #mon"
	next "dall'infatuazione."
	done

BlueFluteDesc:
	ctxt "Sveglia i #mon"
	next "addormentati."
	done

YellowFluteDesc:
	ctxt "Cura i #mon"
	next "dalla confusione."
	done

BlackFluteDesc:
	ctxt "Respinge i #mon"
	next "selvatici."
	done

WhiteFluteDesc:
	ctxt "Attira i #mon"
	next "selvatici."
	done

GreenFluteDesc:
	ctxt "Libera i #mon"
	next "dal furto di PS."
	done

OrangeFluteDesc:
	ctxt "Ferma ogni effetto"
	next "meteo in lotta."
	done

PurpleFluteDesc:
	ctxt "Annulla le barrie-"
	next "re in lotta."
	done

ShopTicketDesc:
	ctxt "Dà accesso a un"
	next "negozio segreto."
	done

SootSackDesc:
	ctxt "Un sacco per la"
	next "cenere vulcanica."
	done

GoldTokenDesc:
	ctxt "Si può scambiare"
	next "con dei premi."
	done

OreCaseDesc:
	ctxt "Custodia per i"
	next "metalli fusi."
	done

SmelterDesc:
	ctxt "Fonde Minerali e"
	next "Carbone ovunque."
	done

PowerHerbDesc:
	ctxt "Carica le mosse a"
	next "2 turni. (Tenuto)"
	done

CageKeyDesc:
	ctxt "Apre le celle"
	next "della prigione."
	done

BurntBerryDesc:
	ctxt "Una Baccarancia"
	next "bruciacchiata."
	done

MoonStoneDesc:
FireStoneDesc:
ThunderStoneDesc:
WaterStoneDesc:
LeafStoneDesc:
SunStoneDesc:
DawnStoneDesc:
ShinyStoneDesc:
DuskStoneDesc:
TradeStoneDesc:
	ctxt "Fa evolvere certe"
	next "specie di #mon."
	done

ExpertBeltDesc:
	ctxt "Alza le mosse su-"
	next "perefficaci.(Ten.)"
	done

DynamiteDesc:
	ctxt "Candelotto rosso"
	next "molto esplosivo."
	done

GoldDustDesc:
	ctxt "Polvere dorata."
	next "Vale poco."
	done

MiningPickDesc:
	ctxt "Si usa per estrar-"
	next "re strumenti."
	done

TMCaseDesc:
	ctxt "Custodia che con-"
	next "tiene MT e MN."
	done

SafeGogglesDesc:
	ctxt "Immunità a grandi-"
	next "ne, sabbia, spore."
	done

RedJewelDesc:
BrownJewelDesc:
BlueJewelDesc:
WhiteJewelDesc:
PrismJewelDesc:
	ctxt "Antica gemma dalle"
	next "Rovine di Naljo."
	done

BigNuggetDesc:
	ctxt "Una grossa pepita"
	next "d'oro puro."
	done

HeatRockDesc:
	ctxt "Giornodisole dura"
	next "otto turni."
	done

DampRockDesc:
	ctxt "Pioggiadanza dura"
	next "otto turni."
	done

IcyRockDesc:
	ctxt "La grandine dura"
	next "otto turni."
	done

SmoothRockDesc:
	ctxt "Terrempesta dura"
	next "otto turni."
	done

LightClayDesc:
	ctxt "Le mosse barriera"
	next "durano otto turni."
	done

ShellBellDesc:
	ctxt "Recupera PS col-"
	next "pendo il nemico."
	done

KegofBeerDesc:
	ctxt "Alcolico prodotto"
	next "a Rijon."
	done

GrassRingDesc:
	ctxt "Alza Dif. Spec. ma"
	next "riduce la Difesa."
	done

FireRingDesc:
	ctxt "Alza la Difesa ma"
	next "riduce Dif. Spec."
	done

WaterRingDesc:
	ctxt "Alza l'Attacco ma"
	next "riduce l'elusione."
	done

ThunderRingDesc:
	ctxt "Alza Att. Spec. ma"
	next "riduce precisione."
	done

MoonRingDesc:
	ctxt "Alza l'elusione ma"
	next "cala la Velocità."
	done

ShinyRingDesc:
	ctxt "Alza la precisione"
	next "e cala l'elusione."
	done

DawnRingDesc:
	ctxt "Alza la Velocità,"
	next "riduce precisione."
	done

DuskRingDesc:
	ctxt "Il suo effetto è"
	next "sconosciuto."
	done

ShinyBallDesc:
	ctxt "Rende cromatico il"
	next "#mon catturato."
	done

PoisonGuardDesc:
	ctxt "Evita l'avvelena-"
	next "mento. (Tenuto)"
	done

BurnGuardDesc:
	ctxt "Evita la scottatu-"
	next "ra. (Tenuto)"
	done

FreezeGuardDesc:
	ctxt "Evita il congela-"
	next "mento. (Tenuto)"
	done

SleepGuardDesc:
	ctxt "Evita il sonno."
	next "(Tenuto)"
	done

PrzGuardDesc:
	ctxt "Evita la paralisi."
	next "(Tenuto)"
	done

ConfuseGuardDesc:
	ctxt "Evita la confusio-"
	next "ne. (Tenuto)"
	done

MagmarizerDesc:
	ctxt "Scatola piena di"
	next "energia magmatica."
	done

ElectirizerDesc:
	ctxt "Scatola piena di"
	next "energia elettrica."
	done

PrismScaleDesc:
	ctxt "Squama lucente che"
	next "emette arcobaleni."
	done

DubiousDiscDesc:
	ctxt "Congegno traspa-"
	next "rente. Dati dubbi."
	done

RazorClawDesc:
	ctxt "Più brutti colpi."
	next "(Tenuto)"
	done

RazorFangDesc:
	ctxt "A volte il nemico"
	next "tentenna. (Tenuto)"
	done

ProtectorDesc:
	ctxt "Una protezione"
	next "rigida e pesante."
	done

OrngApricornDesc:
	ctxt "Una Ghicocca"
	next "arancione."
	done

CyanApricornDesc:
	ctxt "Ghicocca ciano."
	done

GreyApricornDesc:
	ctxt "Ghicocca grigia."
	done

PrplApricornDesc:
	ctxt "Ghicocca viola."
	done

ShnyApricornDesc:
	ctxt "Una Ghicocca"
	next "cromatica."
	done

WiseGlassesDesc:
	ctxt "Potenzia le mosse"
	next "speciali. (Tenuto)"
	done

MysteryTcktDesc:
	ctxt "Per volare alla"
	next "Zona Misteriosa."
	done

OrphanCardDesc:
	ctxt "Tiene il conto dei"
	next "Punti Orfano."
	done

QRScannerDesc:
	ctxt "Decifra i codici"
	next "QR."
	done

GasMaskDesc:
	ctxt "Protegge da tossi-"
	next "ne letali."
	done

FakeIDDesc:
	ctxt "Falsa carta d'i-"
	next "dentità di Naljo."
	done

FluffyCoatDesc:
	ctxt "Ti protegge dalle"
	next "basse temperature."
	done

RoofCardDesc:
	ctxt "Dà accesso al tet-"
	next "to della prigione."
	done

LabCardDesc:
	ctxt "Apre la porta del"
	next "laboratorio Phlox."
	done

FerryTicketDesc:
	ctxt "Traghetto per il"
	next "Percorso 86."
	done

GrappleHookDesc:
	ctxt "Utile per scalare"
	next "luoghi elevati."
	done

QuickBallDesc:
	ctxt "Cattura meglio al"
	next "primo turno."
	done

DuskBallDesc:
	ctxt "Cattura meglio al"
	next "buio o in grotta."
	done

RepeatBallDesc:
	ctxt "Cattura meglio se"
	next "già nel #dex."
	done

TimerBallDesc:
	ctxt "Cattura meglio col"
	next "passare dei turni."
	done

CageCardDesc:
	ctxt "Apre una porta del"
	next "laboratorio Phlox."
	done

EagulouBallDesc:
	ctxt "La Ball del Parco"
	next "Eagulou."
	done

TimeMachineDesc:
	ctxt "Ti fa viaggiare"
	next "nel tempo<...>?"
	done

TokenTrackerDesc:
	ctxt "Conta i Gettoni"
	next "d'Oro trovati."
	done
