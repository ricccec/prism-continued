# Glossario — termini ufficiali italiani Pokémon (Gen 2/3)

Fonte primaria: terminologia ufficiale dei giochi italiani. In caso di dubbio
su un termine non elencato: lasciare l'inglese e segnalarlo in fondo al file.

## Sistema / UI
| EN | IT |
|---|---|
| Trainer | Allenatore |
| HP | PS |
| PP | PP |
| Lv / Level | L. / livello |
| Attack/Defense/Speed | Attacco/Difesa/Velocità (menu: Att/Dif/Vel se stretto) |
| Special Attack/Defense | Att. Speciale / Dif. Speciale |
| Item(s) | Strumento/i |
| Key Item | Strumento base |
| Bag | Borsa |
| Pack | Borsa |
| Party | Squadra |
| Box | Box |
| Move | Mossa |
| TM / HM | MT / MN |
| Badge | Medaglia |
| Gym | Palestra |
| Gym Leader | Capopalestra |
| Elite Four | Superquattro |
| Champion | Campione |
| Pokédex | Pokédex |
| Poké Ball | Poké Ball |
| Pokémon Center | Centro Pokémon |
| Poké Mart | Pokémon Market (corto: Market) |
| Nurse | Infermiera |
| Wild Pokémon | Pokémon selvatico |
| Shiny | cromatico |
| Trade | scambio |
| Battle | lotta |
| Faint(ed) | esausto / KO |
| It's super effective! | È superefficace! |
| It's not very effective... | Non è molto efficace... |
| Critical hit! | Brutto colpo! |
| Missed! | Mancato! |
| grew to level X | sale al livello X |
| learned X | impara X |
| evolved into X | si è evoluto in X |
| Save | Salvataggio / salvare |
| Options | Opzioni |
| Nickname | soprannome |
| Egg | Uovo |
| Berry | Bacca |
| Apricorn | Ghicocca |
| Repel | Repellente |
| Rare Candy | Caramella Rara |
| Potion / Super / Hyper / Max | Pozione / Superpozione / Iperpozione / Pozione Max |
| Revive | Revitalizzante |
| Antidote | Antidoto |
| Escape Rope | Fune di Fuga |
| Fishing Rod (Old/Good/Super) | Amo (Vecchio Amo / Buon Amo / Super Amo) |
| Bicycle | Bicicletta (Bici) |

## Tipi
Normal=Normale, Fire=Fuoco, Water=Acqua, Grass=Erba, Electric=Elettro,
Ice=Ghiaccio, Fighting=Lotta, Poison=Veleno, Ground=Terra, Flying=Volante,
Psychic=Psico, Bug=Coleottero, Rock=Roccia, Ghost=Spettro, Dragon=Drago,
Dark=Buio, Steel=Acciaio, (Prism) Gas=Gas?, Sound=Suono?, Tri=Tri? —
i tipi custom di Prism (Gas, Sound, Tri...) si traducono solo se il nome
italiano resta ≤8 char: Gas→Gas, Sound→Suono, Tri→Tri.

## Stati
sleep=sonno (addormentato), poison=avvelenato, burn=scottatura (scottato),
freeze=congelato, paralysis=paralisi (paralizzato), confusion=confusione.

## Città Kanto (solo citazioni)
Pallet=Biancavilla, Viridian=Smeraldopoli, Pewter=Plumbeopoli,
Cerulean=Celestopoli, Vermilion=Aranciopoli, Lavender=Lavandonia,
Celadon=Azzurropoli, Fuchsia=Fucsiapoli, Saffron=Zafferanopoli,
Cinnabar=Cremisopoli, Indigo Plateau=Altopiano Blu.

## Città Johto (solo citazioni)
New Bark=Borgo Foglianova, Cherrygrove=Amarantopoli(?verificare),
Violet=Violapoli, Azalea=Azalina, Goldenrod=Fiordoropoli,
Ecruteak=Amarantopoli(?verificare conflitto), Olivine=Olivinopoli,
Cianwood=Baiazzurra(?verificare), Mahogany=Mogania, Blackthorn=Ebanopoli.
NB: se un nome Johto serve davvero, verificare su Pokémon Central Wiki
prima di fissarlo (al momento usati solo Borgo Foglianova nell'intro).

## Naljo / Rijon (regioni fan)
NON tradurre i nomi propri: Caper City, Oxalis Town, Acania, Phlox ecc.
restano identici. «region» → «regione di Naljo/Rijon».

## Pokémon
Nomi di specie SEMPRE invariati (nomi internazionali ufficiali in italiano).

## Dubbi aperti
(aggiungere qui ogni termine lasciato in inglese)

- **Final Chance** — meccanica custom di Prism, lasciata in inglese (text/battle.asm).
- **Lava Pool** — mossa/effetto custom di Prism, lasciata in inglese (text/battle.asm).
- **Tower Tycoon** — reso con «Assi della Torre» (text/battle_tower.asm); l'ufficiale Gen4 è «Asso Torre» (Palmer), da confermare per il trio Candela/Blanche/Spark.
- **Poison Heal** → «Fondotossina»: nome IT ufficiale da verificare (text/battle.asm).
- **Battle Tower** → «Torre Lotta» (ufficiale), usato in battle_tower.asm.

Da item_descriptions.asm:
- «(Hold)» reso con «(Tenuto)»; dove non entrava nei 18 char, «(Ten.)». Da uniformare se si preferisce altro (es. «(In mano)»).
- Luoghi/meccaniche fan tradotti descrittivamente: Provincial Park→Parco Provinciale, Haunted Mansion→Maniero Infestato, Mystery Zone→Zona Misteriosa, Orphan Points→Punti Orfano, Route 86→Percorso 86. Verificare coerenza quando si tradurranno maps/landmarks.
- Nomi strumento citati nelle descrizioni, da allineare a item_names.asm: Gold Token→Gettoni d'Oro (TokenTracker), Ore→Minerali e Coal→Carbone (Smelter), Oran Berry→Baccarancia (Burnt Berry).
- Pink Bow: tradotto «mosse Folletto» (fairy, nome Gen 6) — confermare.
- Calcium: «Alza le Speciali» (Gen 2 ha Speciale unificato in Att./Dif. Spec.) — eventualmente riformulare.
- Magnet Train→Magnetotreno, Silph Co.→Silph SpA (ufficiali).

- **Coin Case** — DECISO (24/12/2026): «Portamonete» (nome ufficiale, 11 char).
  item_names.asm aggiornato (era «Salvadanaio») e tutti i dialoghi allineati
  (common.asm, stdtext.asm, SpurgeGameCorner, OwsauriGameCorner, bingo).
- **Fossil Case** — DECISO (24/12/2026): «PortaFossili» (già in item_names.asm);
  dialoghi di common.asm allineati. «Fossil» come nome comune resta «Fossile».
- **Town Map** — DECISO (24/12/2026): «Cartina» (ufficiale). TownMapText,
  Route69SouthGate, Route77 e la voce «Mappa» del menu start allineati.
- **TokenTracker** — dispositivo custom di Prism, lasciato invariato.
- **#mon Pal / #mon Handbook / #mon Graph** — titoli di riviste
  (MagazineBookshelfText), lasciati in inglese.
- **TBA.** — placeholder di debug (_AddSignpostText), lasciato invariato.
- **monete gioco** — «game coins» della Sala Giochi: verificare se l'ufficiale
  Gen 2 usa «gettoni» o «monete».

### Nomi mosse (battle/moves/move_names.asm) — RISOLTO il 24/12/2026
Verifica completa riga per riga su Pokémon Central Wiki («Elenco delle mosse»
+ pagine singole per le mosse Gen 4-6). 7 correzioni applicate (EN → vecchio → ufficiale):
- Counter → Contatore → **Contrattacco**
- Night Shade → Ombranotte → **Ombra Nott.** (ufficiale «Ombra Notturna», 14 char:
  abbreviazione col punto, nessuna abbreviazione ufficiale GBC/GBA reperita)
- Lick → Lecciolingua → **Leccata**
- Thunder Fang → Tuonodenti → **Fulmindenti**
- Sky Attack → Att. Cielo → **Aeroattacco**
- Moonblast → Forzaluna → **Forza Lunare**
- Play Rough → Giocoduro → **Carineria**

Confermate come abbreviazioni dei nomi ufficiali >12 char: Att. d'Ala (Attacco
d'Ala), Mov. Sismico (Movimento Sismico), Megassorbim./Gigassorbim., Att. Rapido
(Attacco Rapido), Teletraspor. (Teletrasporto), Autodistruz. (Autodistruzione),
Trasformaz. (Trasformazione), Destinobbl. (Destinobbligato). **VentoDiFata**
(ufficiale «Vento di Fata», 13 char): spazi compressi invece del punto, da
confermare se si preferisce «Vento di Fa.». Le mosse custom di Prism (Final
Chance→UltimaChance, Lava Pool→Pozza Lavica, Laughing Gas, Prism Spray, Power
Ballad, Freeze Burn, Metallurgy, Storm Front, Dust Devil, Burning Mist, Shock
Smog, Spring Buds, Bass Tremor, Void Sphere, Crystal Bolt, Vaporize, Miasma,
Boil, Steel Eater, Ghost Hammer, Noise Pulse) non sono su wiki e restano come
tradotte. Nota: qui Final Chance e Lava Pool hanno un nome italiano, mentre in
text/battle.asm risultavano lasciati in inglese (voci più sopra) — da uniformare.

### Da data/pokedex/entries lotto 2 (24/12/2026) — categorie dex: RISOLTO il 24/12/2026
Dubbi chiusi con la verifica su Pokémon Central Wiki (pagina «Categoria», tabella completa specie→categoria):
vedi la sezione «categorie specie — verificate» più sotto per l'elenco delle 115 correzioni applicate.
Confermate dall'ufficiale: Mamoswine «Duezanne», Piloswine «Suino», Pineco «Larva», Ponyta/Rapidash
«Cavalfuoco», Steelix «Ferroserpe», Trapinch «Trappola».
- Fan species: Raiwato→«Folgorite» (Fulgurite), Varaneous→«Varano» (Monitor), Phancero→«Glitch» (Glitchbird)
- Odd Keystone reso «Roccianima» (ufficiale Gen 4) in Spiritomb: allineare a item_names.asm se compare come strumento.
- «tochukaso» (Paras) lasciato invariato come nelle voci ufficiali italiane.

### Da move_names.asm / item_names.asm (24/12/2026, limite 12 char + niente accentate VWF)
- Agility → «Agilita» (ufficiale «Agilità», accento vietato nei nomi VWF; rimettere l'accento quando il VWF avrà i glifi).
- X Speed → «Velocita X» (idem).
- Sky Attack → «Att. Cielo» (ufficiale «Attacco dal Cielo», abbreviazione GBC non verificata).
- Rare Candy → «Caram. Rara» — CONFERMATO: è l'abbreviazione ufficiale GBC (wiki, elenco per numero d'indice Gen 2).
- Night Shade → «Ombranotte» (abbreviazione di «Ombra Notturna»).
- Upgrade e Eagulou Ball lasciati invariati (Upgrade è il nome ufficiale; Eagulou è nome proprio Prism).
- Guard di stato Prism (Poison/Burn/Freeze/Sleep/Prz/Confuse Guard) resi con schema «Para-»: Paraveleno, Parascottat., Paragelo, Parasonno, Paraparalisi, Paraconfus.
- Apricorn Prism extra: allineati allo schema ufficiale GBC «Ghicoc.Xxx» (vedi sotto); «Ghicoc.Luc.» (shiny) abbreviato col punto, nessun riferimento ufficiale.

### Nomi strumenti (item_names.asm) — RISOLTO il 24/12/2026
Verifica riga per riga su Pokémon Central Wiki: «Elenco strumenti per numero
d'indice (seconda generazione)» (= nomi ufficiali GBC italiani, già nei 12
char), «Elenco di strumenti in altre lingue», «Elenco di Bacche», pagine
singole (Sacco cenere, Porta MT, Creta luce, Sciarpa seta). 46 correzioni
(EN → vecchio → ufficiale):
- Lucky Punch → Pugnofortuna → **Fortunpugno**
- Revive → Revitalizz. → **Revitaliz.** (grafia GBC)
- Max Revive → Revital. Max → **Revital.Max** (grafia GBC, senza spazio)
- Max Repel → Repell. Max → **Repell.Max** (grafia GBC, senza spazio)
- Lemonade → Limonata → **Lemonsucco** (ufficiale GBC)
- Old Rod → Vecchio Amo → **Amo Vecchio**
- Good Rod → Buon Amo → **Amo Buono**
- PP Up → PP Su → **PP-Su** (GBC; HP Up resta «PS Su» come da wiki)
- Soft Sand → Sabbia Fine → **Sabbia Soff.** (abbr. ufficiale GBC)
- Aspear Berry → Baccasprigno → **Baccaperina**
- Rawst Berry → Baccananas → **Baccafrago** (Baccananas è la Pinap Berry!)
- Apricorn ufficiali: Ghicocca Ros/Gia/Ver/Bia/Ner/Rsa → **Ghicoc.Rossa /
  Ghicoc.Gial. / Ghicoc.Verde / Ghicoc.Bnca / Ghicoc.Nera / Ghicoc.Rosa**
  (Ghicocca Blu invariata, ufficiale); custom allineati: Ara/Cia/Gri/Vio/Luc →
  **Ghicoc.Aran. / Ghicoc.Ciano / Ghicoc.Grig. / Ghicoc.Viola / Ghicoc.Luc.**
- Mystic Water → Acquamagica → **Acqua Magica** (GBC; il moderno «Acquamistica» è post-GBC)
- TwistedSpoon → Cucchiaio → **Cucch.Torto** (abbr. ufficiale GBC)
- BlackGlasses → Neroocchiali → **Occhialineri**
- Stick → Ramoscello → **Gambo**
- Magnet → Magnete → **Calamita**
- Spell Tag → Cartamagica → **Spettrotarga**
- Heal Powder → Curapolvere → **Polvocura**
- Berry Juice → Succobacca → **Succodibacca**
- Dragon Fang → Zannadrago → **Dentedidrago**
- Dragon Scale → Squamadrago → **Squama Drago**
- Berserk Gene → Genefuria → **Genefurioso**
- Sacred Ash → Cenermagica → **Ceneremagica**
- Burnt Berry → Baccarsa → **Bacca Bruc.** (ufficiale GBC «Bacca Bruciata»)
- Silk Scarf → Sciarpaseta → **Sciarpa Seta** (grafia pre-Gen 9)
- Brick Piece → Pezzomattone → **Mattoncino**
- Soot Sack → Sacca Cenere → **Sacco Cenere** (grafia pre-Gen 6)
- Icy Rock → Rocciagelo → **Rocciafredda**
- Light Clay → Cretaluce → **Creta Luce** (grafia pre-Gen 9)
- Expert Belt → Cintura Pro → **Abilcintura**
- Muscle Band → Fasciaforza → **Muscolbanda**
- Magmarizer → Magmatizz. → **Magmatore**
- Electirizer → Elettrizz. → **Elettritore**
- Protector → Protettore → **Copertura**
- Wise Glasses → Occhialsaggi → **Saviocchiali**

Confermati dall'ufficiale (nessuna modifica): Mega Ball (Great Ball), Luminpolvere,
Antiscottat., Ricarica Tot, PS Su, Caram. Rara, Superrepell., Detector→Cercaoggetti
e Salvadanaio→Portamonete (tenuti i nomi moderni, decisione già presa), Condiv. Esp.,
Bigl. Nave, Latte Mumu, Rapidartigli, Roccia di Re, Bandana, Gambo/Gelomai/Velopuro,
Polvenergia, Radicenergia, Vitalerba, Pietrastante, Mirino, Metalcoperta, Avanzi,
Succodibacca, tutte le Ball (Sub/Velox/Scuro/Bis/Timer/Parco/Rapid/Friend),
le pietre (Pietrabrillo/Pietralbore/Neropietra/Pietrasolare), le rocce
meteo (Rocciacalda/Rocciaumida/Roccialiscia), Conchinella, Evolcondensa,
Crescicappa, Squama Bella, Dubbiodisco, Affilartigli, Affilodente, Vigorerba,
Granpepita, bacche Gen 3 restanti (Baccaliegia, Baccastagna, Baccapesca,
Baccamela, Baccarancia, Baccaki, Baccaprugna, Baccacedro), flauti, Porta MT.
Dialoghi allineati: OwsauriMart, Route81Goodrod, PhloxMart, HaywardMartF2,
HaywardMartF6 (menu bibite), MilosB1F (Lemonsucco, genere maschile),
AcquaTutorial, LaurelStick (gambo), LaurelForestPokemonOnly_PikachuQuest
(«Bacca Bruc.» / plurale «Bacche Bruc.»), Route81 (Mattoncini), Route77Jewelers
e event/smelting.asm (Sacco Cenere).
### Da maps_01 (24/12/2026, primi 52 maps/)
- **Haze Badge** → «Medaglia Nebbia» (AcaniaGym; DECISO 24/12/2026, Haze = mossa «Nebbia» ufficiale; la prima resa «Foschia» è stata sostituita).
- **Hive Badge** → «Medaglia Alveare» (ufficiale Gen 2, AzaleaGym).
- **Clathrite Tunnel**, **Saxifrage** (resa «l'isola prigione» come descrizione), **Fambaco**, **Varaneous** — nomi fan invariati; «Naljo Guardian» → «Guardiano di Naljo».
- **Ilex Forest** → «Bosco di Lecci» (ufficiale Gen 2; AzaleaTown, AzaleaCharcoal).
- **Charcoal Kiln** → «Carbonaia»; charcoal (mestiere) → «carbonella»; minecart → «carrello».
- **Game Corner** → «Sala Giochi» (Apartments1B).
- **Battle Arcade** → «Arcade Lotta» (ufficiale Gen 4 da confermare); **Arcade Ticket** → «Biglietto Arcade» (valuta custom, non in item_names.asm).
- **Battle Tent** → «Tenda Lotta» (ufficiale Gen 3); «[SYSTEM READY]» lasciato in inglese (testo di macchina).
- **Tower Tycoon** (singolare) → «Asso della Torre»; il capo = «Capo». Il glossario sopra riporta il plurale «Assi della Torre».
- **BP** (Battle Points, Torre Lotta) → lasciato «BP»; l'ufficiale Gen 4 è «PL (Punti Lotta)», da decidere.
- **Battle Room** → «Sala Lotta»; **Open Level** (menu) → «Liv. Libero»; winning streak → «striscia».
- **Contest Hall** → «Sala Gare» (nome ufficiale Gen 3 da confermare).
- **Love Ball** invariata (ufficiale IT, assente da item_names.asm); Fast Ball → «Rapid Ball» (da item_names.asm).
- Versi adattati: «Rwar!» → «Groar!» (Aggron); «Grrr!» invariato.

### Da maps batch maps_10 (24/12/2026) — Route83-87/Ruins/Saffron/Saxifrage/Seashore/Seneca/Sevii
- **Marsh Badge → «Medaglia Palude»** (ufficiale Gen 1/2, SaffronGym); **Raucous Badge / Psi Badge** → «Medaglia Fragore» / «Medaglia Psico» (24/12/2026, vedi schema unico in maps_02).
- **Copycat** (SaffronCopycatsHouse) — DECISO (24/12/2026): «Imitatrice» nei dialoghi.
- **Mr. Psychic** invariato (nome proprio); insegna resa «Casa di / Mr. Psychic».
- Insegna Zafferanopoli: «Shining, Golden Land of Commerce» → «Splendente terra / d'oro e commercio» (slogan ufficiale Gen 2 IT non verificato).
- **Fighting Dojo → «Dojo di Lotta»**; Karate King → «Re del Karate»; Karate Master → «Maestro di Karate»; **Kiyo / Koichi** invariati.
- Landmark da engine/landmarks.asm riusati: Grotta Mound, Tunnel Clathrite, Caverne Firelight, Caverne Seneca, Rovine Naljo, Canale Tunod, Valle Castro, Isola Saxifrage, Percorso 73/78.
- Strumenti citati (da item_names.asm): Chiave Prism, Gemma Prism/Rossa/Blu/Bianca/GemmaMarrone, ID Falso, Rampino (Grapple Hook), Maschera Gas, Cinturanera, Antiscottat.
- **Murum / Telum** (leve dei puzzle nelle Rovine, latino) invariati; switch → «leva» (coerente con maps_05), on/off → alzata/abbassata.
- **Warden** (Saxifrage) → «direttore» (del carcere).
- Versi: «Zut zutt!» (Raiwato), «Gyaoo!!!» (Articuno), «Fearry: Feero!» invariati; «Round 1: FIGHT!» / «FATALITY!» (gag Mortal Kombat, Route83) lasciati in inglese.
- **Seagallop/Southerly Airport**: «aeroporto di Southerly» (fan); Battle Arcade → «Arcade Lotta» (coerente).
- **NRR 33** (classe tappi antirumore, SaxifrageGym) invariato: sigla tecnica reale.

### Da engine/*.asm UI (24/12/2026, secondo lotto)
- **OT** (Original Trainer) → «AO/» (stats_screen.asm): abbreviazione ufficiale Gen 2 IT da verificare (A.OR.? M.A.?).
- **Bug** nel Pokédex (ricerca per tipo, campo fisso 8 char) → «Coleot.» — abbreviazione GBC ufficiale da verificare.
- Menu voce Pokédex « Pag. Area Ver Stam» (pokedex.asm): posizioni cursore hardcodate a col 1/6/11/15, le etichette devono restare a quelle colonne; «Ver»=Verso (Cry) e «Stam»=Stampa (Prnt) sono compresse per forza — migliorabili solo spostando il cursore.
- Naming screen: UPPER/lower/DEL/END → «MAIUSC»/«minusc»/«CANC»/«FINE» (righe griglia a 17 char fissi, zone di selezione per x<3/x<6, etichette solo display).
- **Day-Care Dude / Day-Care Chick** (breeding.asm) → «tizio della Pensione» / «tipa della Pensione»: da allineare quando si tradurranno i dialoghi della Pensione.
- Able/Not able (compatibilità MT nel menu squadra, col 12, max 8 char) → «Può» / «Non può».
- ABLE/UNABLE/FIRST/SECOND/THIRD (selezione Torre Lotta) → IDONEO/ESCLUSO/PRIMO/SECONDO/TERZO.
- **Equality River** (signpost.asm) — nome di luogo fan, lasciato in inglese come gli altri landmark Naljo.
- Nomi default del giocatore (Adam, Jacob, Bruce, Caleb / Cyan, Maria, Laura, Bella) lasciati invariati; «New Name» → «Altro» (menu largo 8 char).
- Pokédex Seen/Own → «Visti»/«Presi»; HT/WT → «ALT»/«PESO».
- party_menu: «Teach which <PK><MN>?» reso standalone «Insegnare a chi?» (il prefisso componibile inglese non stava nei 18 char); unica modifica strutturale: text_jump → text+done.

### Da engine/ landmarks, mart, billspc, scripting, print_types, trainer_notes, token_tracker (24/12/2026)
- **Sevii (FRLG)**: Mt. Ember→«Monte Brace», Kindle Road→«Via Tizzone», One Island→«Primisola», Treasure Beach→«Lido del Tesoro» — da verificare su Pokémon Central Wiki. Ember Brook→«Rio Brace» e Treasure Cove→«Cala del Tesoro» sono luoghi fan resi sullo stesso schema.
- **Old Route 47/48** → «Ex Percorso 47/48» («Vecchio Percorso NN» = 19 char, non entra nei 17 dei landmark).
- **South Rijon Gate** → «Porta Rijon Sud»; «gate»→«Porta» (anche nel token tracker: «Porta Percorso 69/34», «Porta Nord Perc. 61») non verificato sull'ufficiale Gen 2.
- **Battle Arcade** (landmark ChampionIsle) → «Arcade Lotta» (ufficiale Gen 4 da confermare); **Arcade Tickets** → «biglietti Arcade».
- **BP (Battle Points)** → «PL» (Punti Lotta, ufficiale Gen 4). Nelle colonne prezzo dei negozi scambio: « PL», « bigl.», « gett.» (abbreviazioni nostre).
- **Rijon Hideout** → «Covo Rijon»; **Silph Warehouse** → «Deposito Silph»; **Power Plant** → «Centrale» («Centrale Elettrica» = 18 > 17).
- **Tipi** (print_types.asm): campo di 8 tile nella schermata statistiche (divisore a col 9) → Bug=«Coleot.», Ice=«Ghiaccio» (8 esatti); Bird=«Uccello», Fairy=«Folletto»; Gas/Tri/Prism invariati. Categoria mossa PH/SP/ST → FI/SP/ST.
- **Plurali give-item** (scripting.asm): i suffissi inglesi («s», «es», «ies») sono neutralizzati — con quantità >1 il nome resta invariato («Hai ricevuto 3 Pozione»); i casi speciali che sostituiscono l'ultimo carattere sono stati adattati (Superguardie, Fogliargenti/Fogliadori, Barili Birra). Plurale italiano vero richiederebbe asm. ATTENZIONE: se si rinominano quegli item in item_names.asm vanno riallineati i suffissi.
- **Tasche** (scripting.asm): Item/Key/Ball/TM Pocket → «Tasca Strumenti / Tasca Str. Base / Tasca Poké Ball / Tasca MT»; Treasure Bag → «Borsa Tesori». Da confrontare con la futura traduzione della Borsa.
- **PC di Bill**: «Stored/Got <nick>!» → «Messo/Preso <nick>!» (prefisso+nick+! deve stare in 18); «Bye,» → «Addio,»; voci menu nei box stretti: Dati (Stats), Rilascia, Preleva, Deposita, Sposta, Cambia (Switch), Stampa, Esci, A presto! (See ya!).
- **Menu Compra/Vendi/Esci** (mart.asm): il box era largo 5 char di testo, «Compra» ne vuole 6 → allargato il box di 1 tile (`db 08, 07` → `db 08, 08`). UNICA modifica fuori dalle stringhe: verificare a schermo che il bordo non collida col riquadro soldi.
- **Mestieri crafting** (scripting.asm): mining=scavo, smelting=fusione, ball making=fabbricazione Ball, jeweling=gioielleria (nomi nostri).
- **Trainer notes**: etichetta «Met» svuotata (campo di 4 char a col 1-4), frase intera nelle stringhe orario «Preso: mattina/giorno/notte/ignoto»; caratteristiche rese con le formule Gen 4 italiane plausibili ma NON verificate una per una (es. «Fa lunghe sieste», «Sparpaglia le cose», «Lesto alla fuga»).
- **Token tracker**: Overworld Tokens→«Gettoni sparsi», Milestone→«Traguardo», «Phlox Bingo Card N»→«Bingo Phlox N»; piani B2F/B1F/B5F→2PS/1PS/5PS (stile ufficiale); «Happiness Rater»→«Giudice Felicità».
- **Mystery Ticket** nel testo del mart → «Bigl.Mistero» (allineato a item_names.asm).

### Da battle/moves/move_descriptions.asm (24/12/2026)
- **flinch** → «far tentennare» (ufficiale); **evasiveness** → «elusione»; **critical hit ratio** → «tasso di brutti colpi».
- **sandstorm** in Turbopolvere resa «bufera di sabbia» (l'ufficiale «tempesta di sabbia» non entrava con «Può scatenare una»); in Terrempesta resta «Tempesta di sabbia».
- Oltraggio: «confonde chi usa» (chi la usa non entrava); stessa formula in Carica che feri-/sce anche chi usa.
- Gruppi condivisi (più label sullo stesso testo) mantenuti identici all'originale: nessuna descrizione differenziata per mossa.

### Da battle/ability_names.asm + ability_descriptions.asm + menu.asm (24/12/2026)
- Nomi abilità: usati gli ufficiali IT (max 12 char, tutti entrano). VERIFICATI il
  24/12/2026 su Pokémon Central Wiki (Elenco delle abilità in altre lingue): confermati
  Agiltecnica (Unburden), Melma (Liquid Ooze), Rallentatore (Stall), Altalena (Moody),
  Tenacia (Competitive), Rompiforma (Mold Breaker), Mente Locale (Own Tempo),
  Affilama (Sharpness), Inversione (Contrary) e tutti gli altri. UNICA correzione:
  **Poison Heal → «Velencura»** (era «Fondotossina», non ufficiale).
- **Naljo Fury** (abilità custom Prism) → «Furia Naljo»; «?????» placeholder invariato.
- Nomi abilità con accentate (Siccità, Rivalità, Temerarietà, Adattabilità,
  Immunità, Lentifumé): ok nei textbox normali; se mai venissero stampati in VWF
  andranno de-accentati come i nomi mossa.
- **Menu lotta** (battle/menu.asm): Fight→Lotta, Pack→Borsa, Run→Fuga, Team→Squadra,
  Guard→Difesa. Per far entrare «Squadra» il box del menu Pokémon-only è stato
  allargato: start coords `12, 07`→`12, 04`, spacing `6`→`7` — UNICA modifica fuori
  dalle stringhe, verificare a schermo che il box non copra l'HUD.

- Mosse custom Prism tradotte: Final Chance=UltimaChance, Laughing Gas=Gas Esilar., Prism Spray=SpruzzoPrism, Power Ballad=Granballata, Freeze Burn=Gelustione, Lava Pool=Pozza Lavica, Storm Front=Tempesta, Dust Devil=Turbopolvere, Burning Mist=Nebbiardente, Shock Smog=Elettrosmog, Spring Buds=Germogli, Bass Tremor=Bassotremore, Void Sphere=Sfera Vuota, Crystal Bolt=Cristalampo, Metallurgy=Metallurgia, Miasma=Miasma, Vaporize=Vaporizza, Boil=Bollore, Steel Eater=Mangiacciaio, Ghost Hammer=Spettromazza, Noise Pulse=Rumorpulsar.

### Da data/pokedex/entries batch dex_1 (24/12/2026) — categorie specie — VERIFICATE il 24/12/2026
Tutte le 254 voci confrontate con le categorie ufficiali italiane (Pokémon Central
Wiki, pagina «Categoria»). Limite reale del campo: **11 caratteri**, non ~10
(engine/pokedex2.asm:87, `hlcoord 9, 5` su schermo largo 20 tile → colonne 9–19).
Nessuna categoria ufficiale delle specie presenti supera 11 char, quindi nessuna
abbreviazione è servita; i dubbi precedenti erano infondati (Aron/Lairon/Aggron
ufficiale = «Corazza», non «Ferrocorazza»; Zubat line = «Pipistrello» che entra).
Specie custom Prism invariate: Fambaco «Jiu-Jitsu», Libabeel «Aculeo»,
Phancero «Glitch», Raiwato «Folgorite», Varaneous «Varano».
115 correzioni applicate (vecchia→nuova):
Altaria Cinguettio→Canterino; Anorith Gambero→Primaceo; Ariados Zampalunga→Lungazampa;
Armaldo Piastra→Piastre; Azumarill Acqualepre→Acquniglio; Bagon Testadura→Rocciotesta;
Bastiodon Scudo→Schermo; Beldum Ferropalla→Ferrosfera; Blastoise Crostaceo→Carapace;
Bronzong Bronzo→Squibronzo; Bronzor Ferropalla→Bronzo; Cacturne Fantoccio→Spavento;
Chimecho Campanella→Vencampana; Chingling Campanello→Sonaglio; Cradily Cirripede→Lepade;
Cranidos Testata→Cranioso; Crobat Pipistrel.→Pipistrello; Cyndaquil Topofuoco→Fuocotopo;
Ditto Mutaforma→Mutante; Donphan Corazza→Armatura; Drapion Scorpione→Scorpiaccio;
Drifloon Palloncino→Pallone; Dusclops Richiamo→Ipnosguardo; Dusknoir Presa→Pinza;
Electabuzz Elettro→Elettrico; Electivire Fulmine→Saetta; Elekid Elettro→Elettrico;
Exeggutor Cocco→Nocecocco; Exploud Chiasso→Fragore; Flygon Mistico→Magico;
Forretress Bozzolo→Larva; Froslass Terraneve→Suolnevoso; Gabite Caverna→Grotta;
Gible Squalo→Squaloterra; Glalie Volto→Tuttomuso; Gligar Scorpivolo→Aliscorpio;
Gliscor Scorpione→Scorpidente; Golbat Pipistrel.→Pipistrello; Golem Megaton→Megatone;
Growlithe Cucciolo→Cagnolino; Gyarados Atrocità→Atroce; Hariyama Spintone→Sberletese;
Hitmonchan Pugile→Tirapugni; Hitmonlee Calciatore→Tiracalci; Igglybuff Palla→Pallone;
Jigglypuff Palla→Pallone; Jolteon Lampo→Luminoso; Koffing Gasveleno→Velenuvola;
Kyogre Bacinomare→Oceano; Larvitar Pelledura→Peldisasso; Leafeon Verde→Rigoglioso;
Lileep Gigliomare→Fiordimare; Lombre Allegro→Giocoso; Ludicolo Ottimista→Spensierato;
Lugia Tuffo→Immersione; Luxio Scintilla→Favilla; Luxray Occhivivi→Occhiluce;
Machamp/Machoke/Machop Superforza→Megaforza; Magby Fuocovivo→Carbonvivo;
Magmortar Esplosione→Esplosivo; Magnezone Magnetismo→Magnetico; Makuhita Grinta→Coraggio;
Manectric Scarica→Scossa; Masquerain Occhione→Occhi; Meganium Erba→Erbe;
Metagross Zampaferro→Ferrarto; Metang Artiglio→Ferrunghia; Mew Specie→Novaspecie;
Misdreavus Strillo→Strido; Mismagius Magico→Stregone; Onix Serperoccia→Serpesasso;
Phanpy Nasolungo→Nasone; Pichu Minitopo→Topino; Ralts Sentimento→Sensazione;
Rampardos Zuccata→Cranioso; Rayquaza Cielo→Stratosfera; Rhydon/Rhyperior Trivella→Trapano;
Rhyhorn Spuntoni→Punzoni; Scizor Forbice→Chela; Sentret Sentinella→Esplorante;
Shieldon Scudo→Schermo; Shinx Lampo→Baleno; Shuppet Burattino→Pupazzo;
Slowking Regale→Reale; Slowpoke Tontolone→Ronfone; Sneasel/Weavile Artigli→Lamartigli;
Snorlax Dormiglione→Sonno; Snorunt Cappuccio→Cappelneve; Spinarak Sputafilo→Tela;
Squirtle Tartaruga→Tartaghina; Surskit Pattinatore→Sfiorapozze; Swablu Batuffolo→Alidicotone;
Swinub Maialino→Maiale; Sylveon Intreccio→Legame; Taillow Rondine→Rondinella;
Togekiss Giubilo→Festa; Togepi Pallaspina→Pallapunte; Tyranitar Corazza→Armatura;
Tyrogue Zuffa→Baruffa; Ursaring Ibernante→Letargo; Vaporeon Bollagetto→Bollajet;
Venomoth Falena→Velentarma; Victreebel/Weepinbell Carnivoro→Moschivoro;
Wailmer Balenpalla→Balenottero; Wailord Balenone→Megabalena; Weezing Gasveleno→Velenuvola;
Wigglytuff Palloncino→Pallone; Xatu Mistico→Magico; Yanma Alichiare→Alachiara;
Yanmega Libellogre→Libellorco.
- Fambaco/Libabeel (Prism custom): «Jiu-Jitsu» invariato, Needle→«Aculeo».
- Voci con start_asm metrico/imperiale (Exploud, Flareon, Froslass, Golbat):
  struttura asm intatta, tradotte entrambe le varianti (km/miglia, °C/°F, ml/once).

### Da maps batch maps_05 (24/12/2026) — Magikarp Caverns/Merson/Milos/Moraga/Mound/Mt Boulder/Mt Ember
- **Marine Badge / Sprout Badge** → «Medaglia Marina» / «Medaglia Germoglio» (24/12/2026, vedi schema unico in maps_02).
- **Move Relearner** → «Ricordamosse» (ufficiale Gen 4; MoragaMoveRelearner).
- **Jumping Shoes** (strumento evento custom, non in item_names.asm) → «Scarpe da Salto» (MilosB2Fb).
- **Green Orb** → «Sfera Verde» (da item_names.asm); Razor Fang→«Affilodente», Lemonade→«Limonata», Heart Scale→«Squama Cuore», Mystic Water→«Acquamagica», Giga Drain→«Gigassorbim.» (tutti da file nomi già tradotti).
- **The Messenger** (figura leggendaria fan, MagikarpCavernsEnd) → «Messaggero» (descrittivo).
- **switch** dei puzzle Milos → «leva» («<PLAYER> aziona la leva verde!»); i cartelli latini (INVICTVS MANEO ecc.) lasciati in latino.
- **No. 08 / No. 13** (scienziati numerati, cutscene MilosB1F) → «N. 08 / N. 13».
- Ordinali del Gold Token man (db "first@"…) → «primo@…ottavo@»: il buffer è di 8 byte, «settimo@» entra esatto; la riga «<STRBF1> traguardo!» vale al massimo 18 char reali (il checker la segnala per il worst case 10 di STRBF).
- Insegna palestra: schema «Palestra #mon» / «di <città>» / «Capopalestra: <nome>» (coerente con AzaleaTown).
- **Tunod / Rankor** (regioni fan), **Karpman / Lois / Josiah / Erin / Botan / Red-Yellow-Green-Black-Pink Patroller** invariati.
- «BLA» e «TBA.» (placeholder di debug, MtEmberGateway) lasciati invariati.
- Trainer_5 di MtEmber cita i Monty Python («I'm feeling very depressed»): resa letterale, gag mantenuta a senso.

### Da maps batch maps_04 (24/12/2026) — Intro/Jaeru/Laurel/LongTunnel
- **Sparky Badge / Charm Badge** → «Medaglia Scintilla» / «Medaglia Fascino» (24/12/2026, vedi schema unico in maps_02); «This badge» nel testo descrittivo → «Questa Medaglia».
- **Protectors** (lore Naljo, LaurelGate) → «Protettori»; «Naljo opens to the world» (poster Magnetotreno) con Magnet Train→«Magnetotreno».
- **Name Rater** (insegna LaurelCity) → «esperto di nomi» — nome ufficiale Gen 2 IT da verificare, allineare quando si tradurrà `special NameRater`.
- **Fossili** (LaurelLab): Claw/Root/Skull/Armor Fossil → «Fossile Artiglio/Radice/Cranio/Scudo» (ufficiali Gen 3/4); Fossil Case = «PortaFossili» (item_names).
- **sticks/stickers** (LaurelStick): gioco di parole reso «rametti»/«fumetti»; l'item Stick = «Gambo» (item_names, ufficiale); nei dialoghi «un mio gambo».
- **joined the party** (#mon che si uniscono in Laurel Forest) → «si unisce alla squadra!».
- **Curo Shards** → «Scaglie Curo» (item_names: Scaglia Curo); Light Ball → «Elettropalla»; Burnt Berry → «Bacca Bruc.» (ufficiale GBC; plurale «Bacche Bruc.» nei dialoghi di Pikachu).
- **Oceanview** (città fan citata a JaeruPokecenter) invariata.
- «be a wimp» → «coniglio» (epiteto neutro rispetto al genere del giocatore).

### Da maps batch maps_07 (24/12/2026) — Phacelia/Phancero/Phlox/PowerPlant/Prison
- **Cable Club** → «Cavoclub» (ufficiale Gen 2); Colosseum→«Colosseo», Trade Center→«Sala Scambi», **Time Capsule → «Giratempo»** (ufficiale Gen 2); Trade/Battle Machine → «Macchina Scambi/Lotte» (PokecenterBackroom).
- **Phenac City** (Orre, Colosseum) lasciata invariata: nome IT ufficiale da verificare.
- **Veilstone City → «Memoride»**, **Lavaridge Town → «Cuordilava»**, **Unova → «Unima»** (ufficiali; porte PhloxLab2F).
- **Devon Corp → «Devon SpA»** (sullo schema Silph SpA; l'ufficiale RSE è «Devon S.p.A.», da verificare la grafia).
- Bingo (PhloxBingo): card→«cartella», line→«linea»; premi composti riordinati «<STRBF2> <STRBF1>» = riga/colonna/diagonale + prima..quinta / giù/su. GotItem: tolto l'articolo inglese «a/an» (<STRBF1>) dal testo, l'asm che lo calcola resta ma è inerte.
- Interruttori PhloxLab1F: colori tradotti (Rosso/Blu/Verde/Giallo/Marrone) — NON sono i nomi in codice dei Palette Patroller, che restano inglesi.
- **Wigglyjelly!** (password della prigione) lasciata invariata.
- Testi glitch di PhanceroRoom (cartelli Glitch City, versi di Phancero) lasciati invariati di proposito.
- **Exe-gutivo degli Exeggutor**: resa del pun «Executive of Exeggutor» (PhloxLab3F).
- **Acqua Mines / Lonely Caverns / Laurel Forest / Saxifrage** invariati (fan); «Officer:» (dialogo) → «Agente:».
- Lance al figlio: «My child!» → «Figlio mio!» (maschile inevitabile, PowerPlantLobby).

### Da maps batch maps_02 (24/12/2026) — Castro/Clathrite/Dream/Eagulou/Ember/Espo/Faraway/Firelight/Goldenrod
- **Badge fan di Prism** — DECISO (24/12/2026): tutte tradotte in stile ufficiale.
  Fist→Pugno, Star→Stella, White→Bianca, Marine→Marina, Sprout→Germoglio,
  Hail→Grandine, Pyre→Rogo, Muscle→Muscolo, Raucous→Fragore, Psi→Psico,
  Midnight→Notte, Naljo→Naljo, Blaze→Fiamma, Sparky→Scintilla, Charm→Fascino,
  Nature→Natura, Haze→Nebbia. Formula: «la Medaglia <Nome>».
- **Plain Badge** (Johto ufficiale) → «Medaglia Piana» (ufficiale Gen 2;
  DECISO 24/12/2026, la prima resa «Pianura» è stata corretta).
- **Capipalestra Johto** — DECISO (24/12/2026): localizzati coi nomi ufficiali
  italiani nelle stringhe (mai in label/costanti/file): Whitney→Chiara,
  Bugsy→Raffaello, Falkner→Valerio, Morty→Angelo, Chuck→Furio, Pryce→Alfredo,
  Clair→Sandra; Jasmine resta Jasmine. Aggiornati anche trainers/groups/
  whitney.asm e bugsy.asm (gli altri non hanno stringhe nel repo). Kanto
  invariati (Brock, Misty, Sabrina...).
- **Battle Arcade** → «Arcade Lotta» (ufficiale Gen 4 Torre Lotta/Arcade Lotta).
- **Magnet Pass** → «Magnetopass» (ufficiale Gen 2). Magnet Train→Magnetotreno.
- **Game Corner** → «Sala Giochi» (ufficiale); Radio Tower → «Radiotorre»;
  Underground di Fiordoropoli → «sotterranei».
- **Mt. Ember** → «Monte Braciere», **Sevii Islands** → «Isole Sevii»,
  **One Island** → «Primisola» (ufficiali Gen 3).
- **Tin/Brass Tower** → «Torre di Latta» / «Torre d'Ottone» (nomi Gen 2;
  HGSS usa Torre Campana/Torre Bruciata — verificare quale linea tenere).
- **Sprout Tower** → «Torre Sprout» (ufficiale Gen 2).
- **Psychic** (persona) → «sensitivo» (classe ufficiale Gen 2).
- **Park Ball** invariato (ufficiale IT = Park Ball).
- **Palette Patroller** (team cattivi di Prism) e i nomi in codice dei membri
  (Red, Blue, Pink, Green, Yellow) lasciati invariati.
- **Varaneous / Nobu / Koji / DJ Ben / Saxifrage Island / Ember Brook /
  Southerly City / Stamina Challenge** invariati (fan content).
- Goldenrod Cape → «Capo di Fiordoropoli» (fan, ma col nome città ufficiale;
  sul cartello spezzato in due righe per i 18 char).
- «-BELCH-» (Gengar) → «-RUTTO-»; «Myuu<...>» (verso di Mew) invariato.
- Dream world: «dementia» reso «demenza» per mantenere il gioco di parole con
  «dimensione» (DreamSequence).

### Da maps batch maps_03 (24/12/2026) — Goldenrod sotterranei/Gravel/Haunted/Hayward/Heath/Ilex/IlksLab/IntroCave
- **Southland Mall** (grande magazzino di Hayward) — nome fan, invariato.
- **The Messenger** (HeathGymGate) → «il Messaggero»; **Guardians** → «Guardiani»
  (coerente con «Guardiano di Naljo»); **legends** → «i leggendari».
- **Ore Case** → «PortaMineral» (da item_names.asm); Ore→Minerale/i, Coal→Carbone,
  Soot Sack→Sacca Cenere, smelt→fondere (coerenti con item_names/glossario).
- **Egg Appraiser** (HaywardHouse) → «Valutatore di Uova» (nome nostro).
- **Happiness rater** (HappinessRater) → «Giudice Felicità» (già nel token tracker);
  «Grade: S/A/B/C/D» → «Voto: …».
- **Haircut Brothers** (GoldenrodUnderground) → «fratelli parrucchieri»;
  «#mon Salon» → «Salone #mon». Nelle frasi esito taglio il nickname è stampato
  da `text_from_ram`: il testo dopo inizia con « sembra» per stare nei 18.
- **Paleoseismology lab** → «Laboratorio di paleosismologia»; earthquake lab →
  «laboratorio sismico».
- Distributore HaywardMartF6: menu `db` allineato a item_names (Acqua Fresca,
  Gassosa, Limonata); sfere → Sfera Rossa/Blu/Verde, uova → Uovo Rubino/
  Uovo Zaffiro/UovoSmeraldo (da item_names.asm).
- **Mansion Key / Pink Patroller / Rinji / Phillip Ilk /
  Mr. Spandex → sig. Spandex** — nomi fan invariati; Nature Badge →
  «Medaglia Natura» (24/12/2026); Cage Key non citato nei testi.
- Unità di misura in HaywardEarthquakeLab (`db` in start_asm):
  kilometers→«chilometri», miles→«miglia» (<STRBF2>, 10 char max rispettato).
- Citazioni Buddha dei SAGE/MEDIUM in HauntedForest: rese in italiano standard
  (non sono testi ufficiali Pokémon).
- **teal gravestone** → «lapide verde acqua» (enigma colori del Maniero: l'ordine
  rosso, grigio, blu, giallo, marrone, verde acqua è un indizio, mantenuto).

### Da maps batch maps_06 (24/12/2026) — MtEmber/MysteryZone/NaljoBorder/Olcan/Owsauri/Oxalis/Phacelia
- **Mt. Ember** → «Monte Brace» (così in engine/landmarks.asm; maps_02 citava
  «Monte Braciere»: da uniformare su «Monte Brace»).
- **Seagallop Ferry** lasciato invariato (insegna OlcanIsle); il nome IT
  ufficiale FRLG del servizio traghetti è da verificare.
- **Kin Island** invariato (MtEmberSmallRoom): isola Sevii, nome IT ufficiale
  da verificare.
- **Protect Pads** → «Paracolpi» (ufficiale Gen 4; MtEmberWest, item solo
  citato nel testo, il give è commentato e la costante non esiste).
- **Battle Girl** → «Lottatrice» (classe ufficiale; MtEmberWest).
- **Chuck** → «Furio» (24/12/2026, coi Capipalestra Johto localizzati; MtEmberWest).
- **Mystery Zone/League** → «Zona Misteriosa» / «Lega Misteriosa».
- **Hail Badge, Pyre Badge, Muscle Badge** → Medaglia Grandine / Rogo / Muscolo
  (24/12/2026, vedi schema unico in maps_02).
- **Name Rater** (insegna OwsauriCity) → «Esperto di nomi»; ufficiale Gen 2 da
  verificare, allineare quando si tradurrà OwsauriNamerater.
- **Stat Experience** → «Esp. Statistiche» (OwsauriStatEXP); menu statistiche
  PS/Attacco/Difesa/Velocità/Speciale.
- **Freeze Burn** → «Gelustione», **Will-O-Wisp** → «Fuocofatuo»,
  **DynamicPunch** → «Dinamipugno» (MT delle palestre Owsauri/Oxalis/Phacelia).
- **Rankor** (regione fan) invariato; «Rankor Archipelago» → «arcipelago di
  Rankor»; **Mt. Tritorch** → «Monte Tritorch»; Olcan Isle/Southerly City/
  Jaeru City/Hayward City/Spurge City invariati.
- **Orphan Card** → «CartaOrfano» (da item_names.asm); Orphan Points →
  «Punti Orfano»; menu adozione: «Cancel» → «Annulla».
- **Lucky Punch** → «Pugnofortuna», **Shiny Stone** → «Pietrabrillo»
  (da item_names.asm).
- «BLA»/«<...>» placeholder di debug lasciati invariati (MtEmberSouth,
  MtEmberWest, MysteryZoneLeagueGold/Red).
- **game coins** → «monete gioco» (OwsauriGameCorner), coerente col dubbio già
  aperto su gettoni/monete; **Coin Case** → «Portamonete» (24/12/2026).

### Da maps batch maps_08 (24/12/2026) — Prison/ProvincialPark/RijonLeague/Route34-65
- **Roof Card** → «Carta Tetto», **Cage Key** → «Chiave Cella» (da item_names.asm).
- **White Badge** (Joe, Route57Gym) → «Medaglia Bianca» (24/12/2026).
- **Hall of Fame** → «Sala d'Onore» (ufficiale).
- **Equality River** invariato (coerente con signpost.asm); «Equality River Gym» → «Palestra di Equality River».
- Landmark fan resi descrittivi: Cycling Peak→«Picco Ciclabile», Cycling Foothill→«Colle Ciclabile», Rijoh Bridge→«Ponte Rijoh», Origal Maze→«Labirinto Origal», Nugget Pass→«Passo Pepita», Hayward Docks→«Moli di Hayward», Dock Underpass→«Sottopasso moli», Gravel Canyon→«Canyon Gravel», Merson Pass→«Passo Merson», Mt. Boulder Range→«Catena del Boulder», Rainbow Tower→«Torre Arcobaleno» (sul cartello direzioni «TorreArcobaleno» per i 18 char), Southedge Bay→«Baia Southedge», Tan Boat Creek→«Rio Tan Boat», Jaeru Plains→«Piana di Jaeru», Powerline Road→«Via dei Tralicci», Yuva Mila Lake→«Lago Yuva Mila», Castro Field→«Campi Castro», Moraward Path→«Sentiero Moraward», Western Docks→«Moli Occidentali», Naljo Border→«Confine Naljo», Acania Docks→«Moli di Acania», Talrus Foothill→«Pendici Talrus».
- **Talrus Heights** (cartello Lega, con motto latino «E pluribus unum») lasciato invariato.
- **Wigglyjelly / Jigglydoughnut** (password prigione) invariati: giochi di parole su nomi specie, che non si traducono.
- **#bucks** → «#dollari» (ProvincialParkGate).
- Menu ProvincialParkGate ≤15 char (coordinate box hardcodate): «Partecipa», «Offerta weekend», «Istruzioni», «No, grazie», «NN minuti ¥XXXX».

### Da maps batch maps_09 (24/12/2026) — Route66-82
- **Rijon Strait** → «Stretto di Rijon» (cartello Route66; non è in landmarks.asm).
- **Acania Docks** → «Moli di Acania» sui cartelli (coerente con maps_08; il landmark resta «Molo Acania»).
- **Rijon Border** (cartello Route68) → «Confine Rijon» (sullo schema di «Confine Naljo»).
- **Seneca Cavefront** (cartello Route67) → reso «Caverne Seneca» + «La via per la Lega Rijon».
- **warp** (teletrasporto delle Caverne Seneca, Route67Pokecenter) → «teletrasporto».
- Cartello rubato ricorrente «Please stop tak-/ing the signs.» → «Smettetela di ru-/bare i cartelli.» (Route69North/South; la sillabazione spezzata è voluta come in EN).
- **Riddle di Route71West NPC4** («Key, Gym, Psychic. Get it?» di giorno, «Crystal Silk» di notte) — lasciati IN INGLESE: sono indovinelli fonetici (hint all'easter egg del Silk Tunnel); da rivedere se si trova una resa italiana.
- **Ye Shiwen** (nuotatrice olimpica reale, Route66) invariata.
- **Town Map** data dal guardiano (Route69SouthGate) → «Mappa» (coerente con la scelta già aperta su Town Map).
- **The Naljo Prophet** (insegna Route80) → «Profeta di Naljo».
- **jailbird** (Bird Keeper evaso, Route79) → «uccel di galera» (pun mantenuto).
- **good rod / Good Rod** (pun di Route80 e Route81Goodrod) → «un amo proprio buono» / «Buon Amo» (item_names).
- **Fishing guru** → «guru della pesca».
- Metrico/imperiale di Route80 Trainer_1 (start_asm): prefisso «feci @» + «1 chilometro!»/«mezzo miglio!» (le due varianti devono stare in 18 col prefisso).
- **HM02 Fly** → «MN02 Volo»; **HM03 Surf** → «MN03 Surf»; **TM32 Double Team** → «MT32 Doppioteam»; evasiveness → «elusione».
- **Brick Piece** nei dialoghi → «Pezzomattone» invariato al plurale («20 Pezzomattone», convenzione give-item); lo spelling T-W-E del muratore → «V-E-N» (VENTI).
- **Shiny Ball** (Route72Gate) → «Ball rare che rendono cromatico»; ricompensa a 253 #mon.
- Ricette anelli (Route77Jewelers) allineate a item_names.asm: Anello Erba/Fuoco/Acqua/Tuono/AnelloBrillo/Alba/Nero/Luna; ash → «cenere»; Dusk Stone = «Neropietra», Dawn Stone = «Pietralbore».
- **Naljo ID / ID card** (guardia Saxifrage, Route78) → «documento di Naljo» (l'item FAKE_ID è «ID Falso»).
- **negative nancy** → «una lagna»; **naff** → «Fai proprio pena»; **old fart** → «vecchio rudere»; **little brat** → «mezza cartuccia» (neutro di genere).
- **Protein** → «Proteine» (ufficiale); **Running Shoes** → «Scarpe da Corsa».
- Lore di Nobu (Route80Nobu): Guardians → «Guardiani», orbs → «sfere», «the man in red» → «l'uomo in rosso», «last known descendant» → «l'ultima discendenza nota» (neutro); Varaneous/Raiwato/Libabeel/Fambaco invariati.

### Da maps batch maps_11 (24/12/2026) — SilkTunnel/SilphCo/SilphWarehouse/Southerly/Spurge/Torenia/TimeCapsule
- **Shop Ticket** → «Buono Spesa» (da item_names.asm, $BD); **Mine Pick** → «Piccone»; **X Special** → «Att. Spec. X».
- **Midnight Badge, Naljo Badge, Blaze Badge** → Medaglia Notte / Naljo / Fiamma (24/12/2026); formula «<PLAYER> ottiene la Medaglia X!».
- **Rijon League** → «Lega di Rijon» (coerente con «Lega Misteriosa» per Mystery League).
- **Battle Building** (Southerly) → «Palazzo Lotta»; **Transport Hub** → «Snodo Trasporti»; **Pachisi Hall** → «Sala Pachisi» (Pachisi invariato, è il gioco).
- **Battle Tree** (Alola, citato da Blue) → «Albero della Lotta» (ufficiale Gen 7).
- **Stamina Challenge** invariata (fan, come maps_02); **Palmtree Resort** invariato (fan, non in landmarks).
- **Coin Case** → «Portamonete» (24/12/2026); «coins» della Sala Giochi → «monete» nei dialoghi.
- **Frigo** e **#mon Quartz** (ROM hack citate per gag, SpurgeMart) invariati.
- **Silph Co.** → «Silph SpA» nei dialoghi (coerente col glossario); «Mr. Oak» → «sig. Oak».
- Landmark usati da engine/landmarks.asm: Radura Espo, Bosco Espo, Monte Brace, Primisola, Caverne Seneca, Magnetotreno, Zona Misteriosa, Fiordoropoli.
- Pun adattati: «Southerly is north → Esilarante» (resa letterale), «That's not cool → non è per niente cool», «That's low → Colpo basso», «Geodes and Geodude → Geodi e Geodude», «rated E for Everyone → per tutte le età».
- Insegne palestra a 2 box: «Palestra di <città>» + «Capopalestra: <nome>» (Southerly, Spurge); a cartello LOAD su 3 next (Torenia, Edison).

### Da maps batch maps_12 (24/12/2026) — Torenia/TradeCenter/TrainerHouse/TunodWaterway
- blockdata/map_headers/map_scripts/map_triggers/second_map_headers.asm: solo INCBIN/INCLUDE/SECTION, niente dialoghi; TreasureBeach.asm non ha testi.
- **TradeCenter**: «Your friend is ready» → «L'altro giocatore è pronto» (neutro di genere, il partner di link può essere chiunque).
- **Pachisi**: il pun «I always "die"» (dado/morire) reso «"Muoio" sempre», virgolette mantenute.
- **Southerly** (città fan) invariata; Magnet Train → «Magnetotreno» (coerente).

### Da trainers/class_names.asm (24/12/2026) — limite 12 char (buffer 13 col terminatore), niente accentate
- Ufficiali Gen 2 usati (VERIFICATI il 24/12/2026 su Pokémon Central Wiki, pagine
  delle singole classi): Bullo, Pupa, Scolaro, Pescatore, Nuotatore/Nuotatrice,
  Marinaio, Bellezza, Scienziato, Sensitivo, Saggio, Medium, Fantallen., Chitarrista,
  Giocoliere, Cinturanera, Scassinatore, Mangiafuoco, Sciatrice, Gemelle, Snowboarder,
  Campione, Superquattro, Capopalestra (tutti i «Leader»), Rivale.
- Correzioni della verifica 24/12/2026 (traduzione a memoria → ufficiale): Bird Keeper
  Ornitologo→**Avicoltore**; Bug Catcher Entomologo→**Pigliamosche**; Gentleman
  Signore→**Gentiluomo**; Teacher Maestra→**Insegnante**; Super Nerd
  Secchione→**Cervellone**; Hiker Montanaro→**Avventuriero** (ufficiale Gen 2-5;
  «Montanaro» è solo da Gen 6); Biker Motociclista→**Centauro**; Picnicker
  Pic-Picnic→**Picnic Girl**; Camper Campeggiat.→**Campeggista** (ufficiale Gen 2-4,
  entra nei 12; «Campeggiatore» è da ORAS); Officer Agente→**Poliziotto** (ufficiale
  Gen 2; «Guardia» è il nome moderno); Kimono Girl Rag. Kimono→**Kimono Girl**
  (l'italiano ufficiale è identico all'inglese, 11 char); #maniaco→**Mania**
  (Pokémaniac in Gen 2 IT si chiamava proprio «Mania»; Pokéfanatico è da Gen 3);
  Delinquent F/M Teppista→**Tipaccia**/**Tipaccio** (ufficiali pre-Gen 9; Teppista
  è il Punk Guy di XY, classe diversa).
- **Tower Head → «Asso Torre»**: classe fan di Prism, non ufficiale (il Tower Tycoon
  ufficiale Gen 4 è «Boss Torre»); lasciato Asso Torre.
- **#fan** invariato (stampa già POKéfan, = ufficiale Pokéfan).
- **<PKMN> Trainer → «Allenatore»** (classi di Red/Blue/Gold/Kris/Brown/Cal; glifo <PKMN> tolto, il nome resta nei 12).
- Lasciati invariati: **Rocket**, **Palette** (team di Prism), **Battle** (classe dell'Arcade PC: il nome completo stampato è «Battle Arcade PC», tradurre solo la classe peggiorava la resa — da rivedere con l'Arcade), **Cheerleader** (nessun ufficiale Gen 2; 11 char, entra).
- trainers/trainer_names.asm non esiste: i nomi propri stanno in trainers/groups/*.asm (fuori scope; lì c'è anche «Grunt@» dei Rocket, da decidere se «Recluta» quando si tradurranno i gruppi).

### Da event batch (24/12/2026) — move_relearner, smelting, daycare, park_minigame
- **Ricordamosse** (move_relearner.asm): dialoghi tradotti; abbreviazioni tipo a 4 char nel menu mosse (campo fisso 4+@): Norm/Lott/ Vol/Vele/Terr/Rocc/Ucc./ Col/Spet/Acc./Foll/ Gas/Vent/Suon/ Tri/Prsm/Fuoc/Acqu/Erba/Elet/Psic/Ghia/Drag/Buio; Tp16-18 e Crse (tipo ??? di debug) invariati. Classi Phys/Spec/Stat → **Fis./Spec/Stat** (lista nuova: nel resto del gioco la categoria è FI/SP/ST a 2 char, qui il campo è di 4).
- **Minerali della fusione** (smelting.asm, OreNames): Zinco, Rame, Piombo, Ferro, Bronzo, Argento, Rutenio, Oro, Cobalto, **Prism invariato**. «You smelted a X Ore» → «Hai fuso un Minerale di X».
- Menu Cosa fondere (smelting.asm): «Minerale» = 8 char, box allargato di 1 tile (`db 11, 9` → `db 11, 10`) come il precedente di mart.asm — verificare a schermo.
- Nel menu PortaMineral la stringa suffisso « Ore» è stata svuotata (`db "@"`): compare solo il nome del metallo. Etichette prezzo: Worth→«Prezzo», Net Worth→«Valore», Total→«Totale».
- **ash** (fusione carbone) → «cenere»; «collect N ash» → «Hai raccolto N di cenere».
- **Pensione** (daycare.asm): Day-Care Chick/Dude → «tipa/tizio della Pensione» (da engine/breeding.asm); Day-Care Couple → «coppia della Pensione». Nickname dell'Uovo generato: `db "Uovo@"` (coerente con stats_screen.asm; **engine/move_mon.asm riga ~1122 ha ancora `db "Egg@"** per le uova regalo, da allineare quando si tradurrà quel file).
- **Parco Provinciale** (park_minigame.asm): spot → «zona» («Zona n. X»); PA → «Altoparlante»; Park Ball invariato (ufficiale IT); «Lo/La/Le raccogli?» concordati al femminile dove l'oggetto è sempre una Ball.
- bank.asm, pachisi.asm, customization.asm e bingo.asm risultavano già tradotti (altra sessione del 24/12/2026): nessun intervento.

### Da event/*.asm + engine (std_scripts, pokecenter_pc, link, specials, place_on_screen) (24/12/2026, sessione eventi)
- **Infermiera** (text/stdtext.asm): portate le formule ufficiali «Benvenuti al Centro #mon!», «Vuoi che curi i tuoi #mon?», «I tuoi #mon sono in piena forma!», «Ci auguriamo di rivederti.».
- **PC** (text/common.asm): «Acceso il PC.»; menu PC giocatore (pokecenter_pc.asm): Preleva / Deposita / Butta via / Spegni / Esci; «PC di <PLAYER>», «PC di Bill», «Sala d'Onore».
- **place_on_screen.asm**: BP:→«PL:»; etichetta Tickets→«Bigl.», Tokens→«Gettoni» (box 7 char); «Pack ×»→«Borsa ×» (stringa VWF da 5 tile: larghezza da verificare a schermo); Money→«Soldi», Coin→«Monete».
- **link.asm**: PLEASE WAIT!→«ATTENDERE!»; Stats/Trade→«Dati      Scambia» (colonne cursore fisse 2/12); Trade completed!→«Scambio concluso!»; menu Scambia/Annulla: box allargato di 1 tile (`lb bc, 3, 8`) — UNICA modifica fuori dalle stringhe, verificare a schermo.
- **specials.asm**: giorni della settimana per esteso («Domenica@…Sabato@») e suffisso `.day_string` svuotato (`db "@"`); accentate (Lunedì…) ok solo se il giorno finisce in textbox normali, NON in VWF. «Bronze» (nome default del rivale) invariato.
- **move_mon.asm**: `db "Egg@"`→`db "Uovo@"` (allineato a daycare/stats_screen; dubbio chiuso).
- **Bingo** (event/bingo.asm): etichette tabellone a 4 char CARD→«CART», LEFT→«RIM.», LINE→«LIN.»; scritta a tile COMPLETED!→«COMPLETO!» (riuso tile esistenti); «fabbr. Ball» per fabbricazione Ball.
- **Banca Spurge** (event/bank.asm): etichette ATM «In banca»/«Con te» (nomi nostri).
- **Customization**: Model→«Figura» (box 8 char); colori CSS resi liberamente (Blu Dodger, Primavera, Dorato, Mattone, Rosa Acceso, «A scelta»).
- **Card flip**: Coin→«Mon.» (campo 5 char). «monete» confermato ovunque per i game coins (Coin Case ancora invariato).
- **Blackjack**: dealer→«banco», bust→«sballare», Stand→«Stai» (terminologia da casinò, minigioco custom).
- **Poker**: mani in italiano corrente (Coppia…SCALA REALE!), nessun riferimento ufficiale.
- **Move Deleter** → «Dimenticamosse» (HGSS «Dimentica-mosse»: grafia da confermare).
- **HOF Master** (halloffame) → «Asso della Sala» (nome nostro); «N-Time Famer» → «NNN× Sala d'Onore»; Play time → «Tempo» (box 10 char).
- **Elevator**: Roof→«Tetto» (plausibile ufficiale Gen 2, non verificato); sigle piani B1F… invariate.
- **round** (Arcade Lotta, blackjack) lasciato invariato — confrontare con l'ufficiale Gen 4.
- **Muncher** (pachisi, creatura fan) e «Pachisi» invariati; «Tabellone Pachisi» nome nostro.
