# Pokémon Prism

Pokémon Prism is a mod of the Generation II game Pokémon Crystal. It is based on the [pokecrystal](https://github.com/pret/pokecrystal) disassembly. It was originally developed by [RainbowDevs](https://rainbowdevs.com).

This is an unofficial personal fork of Pokémon Prism. RainbowDevs continues to develop the original — the last public release was v0.95 build 254 (August 2023) — but I wanted a space to explore and extend the game on my own. **This is not affiliated with or endorsed by RainbowDevs**.

## Screenshots

> [!IMPORTANT]
> The new areas and quests are still a work in progress. The ROM is not yet ready for a complete playthrough.

![mr-oak](screenshots/mr-oak.png)
![dynamite-guy](screenshots/dynamite-guy.png)
![mt-ember-west](screenshots/mt-ember-west.png)
![ember-south](screenshots/ember-south.png)
![route-52](screenshots/route-52.png)

## Documentation

The `docs/` directory contains in-depth technical documentation built alongside development:

| File | Contents |
|------|----------|
| [`docs/overview.md`](docs/overview.md) | Project structure, ROM layout, subsystem map |
| [`docs/build.md`](docs/build.md) | Build instructions, tool versions, build errors |
| [`docs/codebase-map.md`](docs/codebase-map.md) | Directory map — every subsystem and key file |
| [`docs/maps-and-events.md`](docs/maps-and-events.md) | Map files, NPCs, warps, event scripts |
| [`docs/data-formats.md`](docs/data-formats.md) | Pokémon stats, trainer parties, moves, items, wild tables |
| [`docs/memory-layout.md`](docs/memory-layout.md) | WRAM variables, GBC address space |
| [`docs/macros-and-constants.md`](docs/macros-and-constants.md) | Enum system, constant values, `farcall`/`predef` |
| [`docs/debug-mode.md`](docs/debug-mode.md) | In-game debug menus, `DEBUG_MODE` build flag |

## Developer Tools

Python devtools for working with this codebase live in a separate repo: [**pokeprism-devtools**](https://github.com/ricccec/pokeprism-devtools). Install with:

```bash
pipx install -e <path-to-clone>
```

## Building

To set up the repository and build the ROM, see [**docs/build.md**](docs/build.md). If something's missing, take a look at [**INSTALL.md**](INSTALL.md), which is the original installation guide.
