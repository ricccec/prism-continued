# Traduzione italiana di Pokémon Prism — regole operative

Branch `ita`. Build: `make nodebug RGBDS="$HOME/Progetti/prism-ita/rgbds-0.7.0/"`.
Verifica in emulatore: PyBoy (python3.11 linuxbrew), vedi script nelle sessioni.

## Regole per chi traduce un file

1. **Si traducono SOLO le stringhe tra virgolette** dentro le macro di testo
   (`ctxt`, `text`, `line`, `cont`, `para`, `next`, `nl`, `db "...@"`).
   Mai toccare label, istruzioni asm, costanti, commenti (i commenti si possono
   tradurre ma non è richiesto).
2. **Limite di riga: 18 caratteri** per il testo dei dialoghi (`ctxt/line/cont/para`).
   Conteggio: `#` vale 4 (stampa «POKé»), `<...>` vale 1 («…»), `<PLAYER>` vale
   fino a 7, `<RIVAL>` 7, `<EMON>`/`<BMON>`/`<STRBF1..4>` fino a 10. Le accentate
   valgono 1. Se il testo non entra, spezzare su più righe/para: la struttura
   (numero di righe per box) PUÒ cambiare, le box scorrono.
3. **Caratteri permessi**: ASCII + à è é ì ò ù È É. NIENTE â ô ü œ ecc.
   L'apostrofo è `'` normale. Virgolette: `<``>` apre, `<''>` chiude.
4. **Mai modificare** i control code: `<PLAYER>`, `<RIVAL>`, `#`, `<...>`,
   `<PARA>`, `@`, `<PK><MN>`, `<PO><KE>`, `start_asm`, `text_from_ram`, ecc.
   Il terminatore `@` nelle `db "...@"` resta attaccato alla stringa.
5. **`#mon` → lasciare `#mon`** (stampa POKémon). `#` da solo = POKé.
   `<PK><MN>` = icona PKMN, lasciare.
6. **Nomi propri**: specie Pokémon NON si traducono (nomi internazionali).
   Personaggi (Red, Gold, Lance...) invariati. Città di Naljo e Rijon
   invariate (regioni fan: Caper City, Oxalis Town...). Città di
   Kanto/Johto → nome ufficiale italiano (vedi GLOSSARIO.md).
7. **Mosse, strumenti, luoghi di gioco**: usare SEMPRE il GLOSSARIO.md.
   Termini di sistema (PS, MT/MN, Allenatore, Borsa...) idem.
8. **Registro**: dare del tu al giocatore. Tono colloquiale ma pulito,
   come i giochi Pokémon italiani ufficiali (Gen 2/3). Niente anglicismi
   evitabili. Battute e giochi di parole: adattare, non tradurre letterale.
9. **Genere del giocatore**: in Prism si sceglie ragazzo/ragazza: evitare
   participi/aggettivi riferiti al giocatore quando possibile
   («Sei pronto?» → «Si parte?», «Benvenuto» da NPC generico è ok se
   riferito a "te" neutro... se inevitabile usare il maschile).
10. **Lunghezza nomi**: mosse e strumenti max 12 caratteri + niente
    accentate nei nomi che finiscono in menu VWF (borsa): usare i nomi
    ufficiali italiani che già rispettano 12 char.
11. Dopo ogni lotto di file: rebuild. Due possibili errori:
    - `Assertion failed: ctxt should be text` → quella stringa compressa
      supera la lunghezza non compressa: riformulare (più corta o meno
      caratteri rari).
    - `would overflow ROMX` → banca piena: spostare una sezione in una
      banca libera in `contents/romx.link` (vedi commit 712426d).

## Charset (fatto, commit 712426d)

$d0=à $d1=è $d2=ì $d3=ò $d4=ù $d5=È $d6=' (8 bit) $dc=É $e0=<'> (legacy).
Glifi in `gfx/font/font.png`. Dal 24/12/2026 anche il VWF ha i glifi
accentati (à è ì ò ù È ' É in `gfx/font/vwf_2.png`, posizioni ricalcolate
in `VWFPosList2` in `engine/vwf.asm`): le accentate sono ammesse anche nei
nomi di strumenti/mosse/luoghi.

## Stato avanzamento

- [x] Charset + font + apostrofo corto
- [x] engine/main_menu.asm (menu principale)
- [x] engine/intro_menu.asm (discorso introduttivo)
- [x] text/common.asm, text/battle.asm, text/stdtext.asm, text/judge.asm, text/battle_tower.asm
- [x] items/item_names.asm + item_descriptions.asm
- [x] battle/moves/move_names.asm + move_descriptions.asm
- [x] battle/ability_names.asm + ability_descriptions.asm + battle/menu.asm
- [x] engine/landmarks.asm (nomi luoghi, senza accentate per il VWF)
- [x] engine/*.asm stringhe inline (menu, opzioni, PC, Pokédex UI, pensione, data/ora, crediti, diploma, reset...)
- [x] data/pokedex/entries (254 voci)
- [x] maps/*.asm — 513 file
- [x] trainers/class_names.asm (80 classi) + Grunt→Recluta
- [x] event/*.asm (tutti)
- [x] VWF accentate (glifi in vwf_2.png, PosList2 ricalcolata; Agilità e Velocità X riaccentati)
- [ ] QA giocando: rifinire «Dubbi aperti» del GLOSSARIO (nomi ufficiali da verificare su Pokémon Central), larghezze menu modificate da controllare a vista (fusione minerali, Scambia/Annulla link, menu lotta Squadra/Difesa, distributore F6)
