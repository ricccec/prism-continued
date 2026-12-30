# Maps and Events

How the 461 maps are defined, how event scripting works, and how to add or
modify map content.

---

## Map File Structure

Every map lives in `maps/<MapName>.asm`. Each file follows this layout:

```asm
INCLUDE "macros/map.asm"    ; usually pulled in via includes.asm

; ── Script header ──────────────────────────────────────────────────────────
MapName_MapScriptHeader:

.MapTriggers
    db <trigger_count>
    maptrigger .Trigger0        ; pointer only, one per trigger
    maptrigger GenericDummyScript

.MapCallbacks
    db <callback_count>
    dbw MAPCALLBACK_NEWMAP, .Callback   ; type, pointer — one per callback

.Trigger0:
    priorityjump .TriggerBody   ; see "Map Triggers vs Map Callbacks" below
    end

.TriggerBody:
    ; script bytecode (see Event Scripting below)
    end

.Callback:
    ; script bytecode; must end with `return`, not `end`
    return

; ── NPC dialogue and object scripts ────────────────────────────────────────
MapName_ObjectScripts:

.NPC1Text:
    text "Hello!"
    done

; ── Event header ───────────────────────────────────────────────────────────
MapName_MapEventHeader::
    db 0                      ; filler (always 0)
    db 0                      ; filler (always 0)

.Warps
    db <warp_count>
    warp_def <y>, <x>, <dest_index>, DESTINATION_MAP_CONST

.CoordEvents
    db <coord_count>
    xy_trigger <trigger_id>, <y>, <x>, <script_ptr>

.BGEvents
    db <bg_count>
    signpost <y>, <x>, SIGNPOST_TYPE, <text_or_script_ptr>

.ObjectEvents
    db <object_count>
    person_event SPRITE_ID, <y>, <x>, SPRITEMOVEDATA_TYPE, \
                 <palette>, OBJECTTYPE_NORMAL, <text_ptr>, \
                 <function_ptr>, EVENT_OPTIONAL_FLAG
```

### Local label scoping

Dotted labels (`.Trigger0`, `.Callback`, ...) are RGBDS locals scoped to the
nearest preceding non-dotted label — here, `MapName_MapScriptHeader:`. A
reference like `maptrigger .Trigger0` only resolves correctly as long as
`.Trigger0`'s definition sits somewhere between that global label and the
*next* one (`MapName_ObjectScripts:` above). It doesn't need to be
immediately below — it can sit anywhere in that span, including after
unrelated content — but move it past the next global label and it silently
becomes a different symbol scoped to that label instead, breaking the
reference. To place a trigger/callback body anywhere else in the file
regardless of scope (e.g. below the event header, alongside NPC scripts),
give it a real global label instead of a dotted one.

### `warp_def` fields

```
warp_def <y>, <x>, <dest_index>, MAP_CONST
```
`dest_index` indexes into the destination map's own `.Warps` list (0-based).
To land at the first warp of the destination, use 0.

### `person_event` fields

```
person_event SPRITE, y, x, MOVEMENT, PALETTE, TYPE, TEXT, FUNCTION, FLAG
```

| Field | Values |
|-------|--------|
| `SPRITE` | `SPRITE_*` constant from `constants/sprite_constants.asm` |
| `MOVEMENT` | `SPRITEMOVEDATA_*` — stationary, wander, follow, etc. |
| `PALETTE` | `PAL_NPC_*` |
| `TYPE` | `OBJECTTYPE_NORMAL`, `OBJECTTYPE_TRAINER`, `OBJECTTYPE_ITEM`, … |
| `TEXT` | Pointer to a text block or script |
| `FUNCTION` | Extra function pointer (often -1 / `$ff`) |
| `FLAG` | `EVENT_*` flag — object hidden when flag is set, or when flag is clear with `EVENT_NOT \| EVENT_*` (`appear`/`disappear` respect the inversion); use `-1` for always-visible |

### How many objects a map may have

**A map may declare at most 15 object events**, and NPCs, trainers and boulders
all count against that one number — they are every one of them `person_event`s
under the single `.ObjectEvents` list. It is not 15 of each; it is 15 total.

The limit is a fixed WRAM array, not the count byte. At map load,
`ReadObjectEvents` → `CopyMapObjectHeaders` (`home/map.asm`) copies the list into
`wMapObjects` (`wram.asm`), which is exactly `NUM_OBJECTS` = 16 slots
(`constants/wram_constants.asm`). Slot 0 is always the player
(`map_object wPlayer`), leaving slots 1–15 for the map. The copy is **unclamped**:
give a map a 16th object and `CopyMapObjectHeaders` writes it straight past
`wMap15Object` into the WRAM that follows (`wObjectMasks` and on). It assembles
cleanly and corrupts at load — there is no build error and no in-engine guard, so
this is a thing to *not do*, checked by `prism-maplint`'s `object-overflow` rule
rather than by the toolchain. The largest maps in this repo (e.g. EspoForest,
MtEmberSouth) sit exactly on 15.

Note this is the `db <object_count>` byte the engine trusts, not the number of
lines under it. Over-declaring the count (`db 16` above 15 real entries) overflows
just the same, because the copy loops the *count*, reading whatever ROM bytes
follow as a phantom object.

**Warps, coord events and BG events have no such limit.** Their readers
(`ReadWarps`, `ReadCoordEvents`, `ReadSignposts`, all in `home/map.asm`) don't copy
into a fixed array — they store the count and a *pointer* into the ROM map header
and iterate in place — so those lists are bounded only by the `db` byte (255) and
by practical concerns.

#### A second, tighter number: 12 on screen at once

Distinct from the 15 a map may *declare* is how many objects can be *live and
animated* simultaneously: `wObjectStructs` holds `NUM_OBJECT_STRUCTS` = 13 of them
(40 bytes of runtime state each — facing, step frame, action…), player included,
so 12 for everything else. This is the array the overworld instantiates into as
objects come on screen; it is the number closest to the Game Boy's sprite/OAM
pressure, though the real sprite ceiling is the VRAM walk-frame tile budget, not
this array. Neither of these two numbers is the GB's 40-sprite OAM hardware limit
directly.

| Number | Symbol | Array | Means |
|--------|--------|-------|-------|
| **15** | `NUM_OBJECTS` − 1 | `wMapObjects` | object events a map may **declare** — hard cap; overflow corrupts WRAM |
| **12** | `NUM_OBJECT_STRUCTS` − 1 | `wObjectStructs` | objects **live/animated** at once — the runtime ceiling |

### `signpost` types

| Constant | Behaviour |
|----------|-----------|
| `SIGNPOST_READ` | Show text on A-press |
| `SIGNPOST_UP` | Trigger only facing up |
| `SIGNPOST_ITEM` | Contains hidden item |
| `SIGNPOST_SCRIPT` | Run a script instead of text |

---

## Event Scripting

Scripts are bytecode sequences interpreted by `home/scripting.asm` with command
implementations in `engine/scripting.asm`.

### Common script commands

See [script-cheatsheet.md](script-cheatsheet.md) for a full, verified
reference of script commands, movement lists, and text formatting macros —
including the two distinct conditional systems (`iftrue`/`iffalse`/`if_equal`
vs. `sif`/`then`/`selse`/`sendif`) and common gotchas.

### Script variable IDs

Script variables are single-byte values stored in `wSpriteMovementByte` area.
Common IDs are defined in `constants/script_constants.asm`.

### Map Triggers vs Map Callbacks

There are two distinct on-load mechanisms, and picking the wrong one causes
subtle bugs (music/state that silently never applies, or that misbehaves on
save-reload). They are not interchangeable.

**`.MapCallbacks`** (`dbw MAPCALLBACK_NEWMAP, .Callback`, types in
`constants/map_setup_constants.asm`) runs straight out of the map header, no
external registration needed. `MAPCALLBACK_NEWMAP` fires on every fresh warp
into the map — but early, during `MapSetupScript_Warp`
(`engine/map_setup.asm`), *before* `PlayMapMusic` runs later in that same
sequence. Anything the callback does to music gets silently overwritten a
few steps later. Worse, `MAPCALLBACK_NEWMAP` **does not fire at all** when
resuming a save file that was made standing on the map — `MapSetupScript_Continue`
skips the callback dispatch entirely and calls `EnterMapMusic` directly.
Callbacks are the right tool for map-load side effects that don't need to
survive that asymmetry (setting a fly flag, hiding an already-collected
sprite, etc.), and the callback script must end with `return`, not `end`.

**`.MapTriggers`** (`maptrigger .Label`) are driven by `DoMapTrigger`
(`engine/events.asm`), called from the ordinary per-frame `PlayerEvents`
loop — i.e. strictly *after* the entire map-setup sequence (warp **or**
continue) has already finished, so nothing overwrites what they do
afterward, and they fire consistently regardless of how the player entered.
This makes them the right tool when timing/entry-method consistency
matters (e.g. overriding music once the base map music has already been
applied).

However, every `.MapTriggers` slot requires the map to have an entry in the
external registry `engine/map_triggers.asm` (`trigger_def MAP_ID, wSomeTriggerByte`),
plus a matching one-byte WRAM variable declared in `wram.asm`. This byte is
what `dotrigger`/`domaptrigger` actually read and write, and it lives in the
SRAM-backed WRAM region, so it **persists across saves**. Skip the registry
entry and `GetMapTrigger` fails silently — `DoMapTrigger` just returns
without ever running any of the map's triggers, no build error, no crash.

Coord events (`xy_trigger id, y, x, .Script`) use this *exact same*
registry and persisted byte under the hood — `RunCurrentMapXYTriggers`
(`home/map.asm`) also calls `CheckTriggers` and only runs the entry when its
`id` field matches the map's current persisted trigger id (`$FF`/`-1` acts
as a wildcard that always matches, including on unregistered maps — every
other value needs the registry entry same as `.MapTriggers` does).

#### The persisted id is a per-map state machine

One WRAM byte is allocated **per map**, not per trigger — every
`.MapTriggers` entry and every `xy_trigger` entry on that map all read/write
that same single byte, registered once (`trigger_def`/`wram.asm`). Treat it
as the map's current *state*: it starts at 0 and only ever moves forward,
via `dotrigger`/`domaptrigger`.

The two consumers read that state differently, though:

- **`.MapTriggers`** uses the id as a direct array index into the header's
  trigger list (`DoMapTrigger` computes `id * 4` to jump straight to that
  slot). So exactly **one** `.MapTriggers` entry is active per state — state
  0 auto-runs list entry 0 on load, state 1 auto-runs entry 1, and so on.
- **`.CoordEvents`** entries each store their own `id` as data and get
  linearly scanned (`cp b`), so any number of coord events can share the
  same id — a whole *set* of them can be live for a given state, gated
  additionally by player position.

Advancing the state with `dotrigger`/`domaptrigger` switches both the
active `.MapTriggers` slot and the active set of coord events at once,
since they're reading the same byte.

A trigger slot in the header runs its target **inline**, synchronously,
during the frame it's detected — which is fine for a two-line pointer, but
anything with real side effects (movement, dialogue, a fade) should instead
use `priorityjump` to hand off to a proper top-level script, exactly like
`.MapTriggers` entries conventionally do throughout `maps/`
(`maptrigger .Trigger` → `.Trigger: priorityjump RealScript / end`).

**One-shot semantics and the freeze gotcha:** `dotrigger <id>` (current map)
and `domaptrigger MAP_ID, <id>` (any map, callable from anywhere — e.g. to
flip a flag on a different map when a battle concludes) move the persisted
trigger id permanently; a `GenericDummyScript` (just `end`) slot at that new
id makes future checks a fast no-op. This is exactly right for "run once,
ever" events (a cutscene, a one-time state flip) — the id survives forever
across warps and saves.

It is the **wrong** tool for logic that must re-evaluate every visit (e.g.
"check a flag and pick different music each time the player enters"): a
trigger that never advances its id gets re-run **every single frame** the
player stands on the map once no other script is active — `DoMapTrigger`
has no "already ran this visit" gate beyond the persisted id itself.
Confirmed empirically in this repo: a coord-event script left without a
`dotrigger`/state-advancing call **froze the game** rather than just
replaying harmlessly. Always make sure a triggered script either advances
its own id/flag or is only reachable once by construction (e.g. gated on an
event flag it also sets).

For state that must be re-derived fresh on *every* load (not one-shot, and
consistent for both warp-in and continue-from-save) without any of the
above, hook `SpecialMapMusic` (`home/audio.asm`) instead — it's consulted by
`GetMapMusic`, which both `PlayMapMusic` and `EnterMapMusic` call before
falling back to the map header's static music byte, so it's the single
place a map's music can be made conditional (e.g. on an event flag) with no
persisted state and no ordering pitfalls. It's already used this way for
the surf-music override.

---

## Map Constants

Map IDs are defined in `constants/map_constants.asm` as `MAP_*` constants and
grouped by region. The grouping also determines which map data section they
belong to in the linker script.

Map block data (visual tiles) is kept separate from map scripts — block data
lives in banks $20–$35, scripts in $36–$44.

---

## Map Connections

Connections define the scrolling seams between adjacent outdoor maps. They are declared in `maps/second_map_headers.asm` immediately after the `map_header_2` for the map:

```asm
map_header_2 CaperRidge, CAPER_RIDGE, 53, NORTH | EAST
connection north, ROUTE_70,       Route70,      5, 0, 10, CAPER_RIDGE
connection east,  ROUTE_71_WEST,  Route71West,  0, 0,  9, CAPER_RIDGE
```

### `connection` fields

```
connection <direction>, <neighbor_id>, <neighbor_label>, <edge_offset>, <neighbor_offset>, <strip_length>, <this_map_id>
```

| Field | Meaning |
|-------|---------|
| `direction` | `north`, `south`, `east`, or `west` |
| `neighbor_id` | Neighbor's map-group constant — provides `GROUP_*`, `MAP_*`, `*_WIDTH`, `*_HEIGHT` |
| `neighbor_label` | Unused (will eventually merge with `neighbor_id`) |
| `edge_offset` | Column (N/S) or row (E/W) along *this* map's edge where the seam starts |
| `neighbor_offset` | Column (N/S) or row (E/W) along the neighbor's opposite edge where the strip begins |
| `strip_length` | How many tiles wide (N/S) or tall (E/W) the visible seam window is |
| `this_map_id` | This map's own constant — provides `*_WIDTH`, `*_HEIGHT` for camera offset calculation |

The connection bitmask in `map_header_2`'s last argument (`NORTH | EAST`) must include a bit for every `connection` you declare; valid bits are `NORTH`, `SOUTH`, `EAST`, `WEST`.

### Alignment diagram

`edge_offset` and `neighbor_offset` describe how the two maps line up along the shared edge.

**North/South** — offsets are columns (x), strip_length is width:

```
col:  0   1   2   3   4   5   6   7   8   9  10  11  12
      [         Route 73 (neighbor, to the north)       ]
                  [     Oxalis City (this map)     ]
                  ^                               ^
           edge_offset=5                  5+strip_length=17
      ^
 neighbor_offset=0

connection north, ROUTE_73, Route73, 5, 0, 12, OXALIS_CITY
```

Oxalis City's left edge is 5 tiles to the right of Route 73's left edge.
The engine copies a 12-tile-wide strip from Route 73's bottom rows into
Oxalis City's north border.

**East/West** — offsets are rows (y), strip_length is height:

```
row:  0  [  Route 68  |  Acania Docks  ]
row:  1  [  Route 68  |  Acania Docks  ]  ← edge_offset=1, neighbor_offset=0
row:  2  [  Route 68  |  Acania Docks  ]
         ...10 rows tall (strip_length=10)

connection west, ACANIA_DOCKS, AcaniaDocks, 1, 0, 10, ROUTE_68
```

Route 68's west border starts 1 row below Acania Docks' top edge.

### Alignment invariant

`(edge_offset − neighbor_offset) × −2` is encoded as the camera-alignment byte so the camera shifts smoothly when crossing the border. Reciprocal connections must have opposite deltas:

```asm
; From Oxalis City north to Route 73:  delta = 5 − 0 = +5
connection north, ROUTE_73, Route73, 5, 0, 12, OXALIS_CITY

; From Route 73 south to Oxalis City:  delta = −3 − 2 = −5  (always opposite)
connection south, OXALIS_CITY, OxalisCity, -3, 2, 19, ROUTE_73
```

---

## Adding a New Map

1. Create `maps/NewMapName.asm` following the structure above.
2. Include `maps/NewMapName.asm` in `maps/map_scripts.asm`.
3. Add the map header to `maps/map_headers.asm`.
4. Add the secondary header to `maps/second_map_headers.asm` (can be in any bank).
5. Add width/height to `constants/map_dimension_constants.asm`.
6. Add the map's `INCBIN` for block data in `maps/blockdata.asm` (blk file can be anywhere; label must end with `_BlockData`).
7. Ensure the linker script (`contents/romx.link`) has capacity in the target bank.

The script header label must end with `_MapScriptHeader`; the event header label must end with `_MapEventHeader`.

---

## Overworld Sprite Movement Types

Defined in `constants/sprite_constants.asm` as `SPRITEMOVEDATA_*`:

| Constant | Behaviour |
|----------|-----------|
| `SPRITEMOVEDATA_SPINRANDOM_SLOW` | Spin randomly, slow |
| `SPRITEMOVEDATA_WALK_LEFT_RIGHT` | Pace left-right |
| `SPRITEMOVEDATA_WALK_UP_DOWN` | Pace up-down |
| `SPRITEMOVEDATA_WANDER_AROUND` | Random wander in small area |
| `SPRITEMOVEDATA_STATIONARY` | Never moves |
| `SPRITEMOVEDATA_POKEMON` | Wild Pokémon (special behavior) |
| `SPRITEMOVEDATA_FOLLOWER` | Follow the player |

---

## Making an NPC walk in from off screen

A cutscene NPC that starts outside the visible screen and walks into frame needs
**two** things. Miss either one and the object is silently deleted: it never
renders, and the script *hangs forever* on `applymovement`.

```asm
; The NPC: SPRITEMOVEDATA_00 is what keeps it alive while off screen
person_event SPRITE_SILVER, 11, 6, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, \
             PERSONTYPE_SCRIPT, 0, ObjectEvent, -1

MyMap_Cutscene:
	appear OBJ_RIVAL              ; required — creates the object struct
	applymovement OBJ_RIVAL, .rival_walks_in
	...
```

### 1. An explicit `appear`

At map load, `InitializeVisibleSprites` (`engine/object_structs.asm`) only
allocates an object struct for objects already inside the on-screen window. An
object placed outside it is never instantiated at all — it has no struct, so it
cannot be drawn and `applymovement` on it is a silent no-op. `appear` is what
forces the allocation, via `_CopyObjectStruct` (`home/map_objects.asm`).

### 2. A movement type that survives off-screen culling

Every frame, `.CheckObjectStillVisible` inside `HandleCurNPCStep`
(`engine/map_objects.asm`) deletes any object that has drifted outside a **12×11
tile window** around the player — *unless* `OBJECT_FLAGS1` bit 1 is set. That bit
is not something a script can set; it comes from the `flags1` column of
`SpriteMovementData` (`data/map_objects.asm`), where **`$02` means "exempt from
culling"**. Most `SPRITEMOVEDATA_STANDING_*` and `SPRITEMOVEDATA_WALK_*` rows are
`$00` and so get culled; `SPRITEMOVEDATA_00` is `$02` and does not.

Note `applymovement` does **not** rescue this. It sets `OBJECT_MOVEMENTTYPE` to
`SPRITEMOVEDATA_SCRIPTED` directly (`home/map_objects.asm`) without re-copying the
movement data, so `flags1` keeps whatever the `person_event` gave it — even though
the `SCRIPTED` row itself is `$02`.

**Why the failure mode is a hang, not just an invisible NPC:** `HandleCurNPCStep`
calls `.CheckObjectStillVisible` first and bails on `ret c` before dispatching the
step type. So `step_end` never runs, `wVramState` bit 7 is never cleared, and
`WaitScriptMovement` (`engine/scripting.asm`) polls that bit forever.

### What is *not* required

- **An event flag.** The last `person_event` argument can stay `-1`. `appear`
  allocates the struct *before* it touches the flag (`Script_appear` →
  `_CopyObjectStruct`, then `ApplyEventActionAppearDisappear`), so a flagless
  object still appears. The flag only controls whether the object is hidden at map
  load and whether that state persists — use one if the NPC should stay gone
  afterwards, not to make `appear` work.
- **A special script pointer.** `ObjectEvent` (`home/map.asm`) is just
  `jumptextfaceplayer` on a generic placeholder text. `PERSONTYPE_SCRIPT` requires
  *some* script pointer and this is the do-nothing default; it plays no part in
  appearing.

### Don't rely on "just past the screen edge"

Without the `$02` exemption the usable margin is **exactly one tile**: the cull
window is 12×11 (`MAPOBJECT_SCREEN_WIDTH`/`_HEIGHT`,
`constants/map_constants.asm`) while the visible area is
`SCREEN_WIDTH/2` × `SCREEN_HEIGHT/2` = 10×9. Placing an NPC "just off screen" and
hoping it survives does not work. With the exemption, start position is
unconstrained.

### Coordinate gotcha

`person_event` y/x are written **y first**, and the macro adds `+4` to both
(`macros/map.asm`). `xy_trigger` y/x are **raw** map coordinates — the engine
subtracts 4 from the player's position before comparing (`home/map.asm`). The two
lists are therefore in different coordinate spaces despite looking alike.

---

## Trainer NPC Setup

Trainer NPCs use `OBJECTTYPE_TRAINER`:

```asm
person_event SPRITE_LASS, 10, 14, SPRITEMOVEDATA_WALK_LEFT_RIGHT, \
             PAL_NPC_RED, OBJECTTYPE_TRAINER, .TrainerText, \
             TrainerLassGroupPointer, EVENT_TRAINER_LASS_1
```

The trainer's party data lives in `trainers/groups/<ClassName>.asm`.
`TrainerLassGroupPointer` is a `dba` (bank+address) pointing to that data.
See [data-formats.md](data-formats.md) for the party format.
