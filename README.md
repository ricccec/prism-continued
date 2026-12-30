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

To set up the repository and build the ROM, see [**build.md**](docs/build.md). If something's missing, take a look at [**INSTALL.md**](INSTALL.md), which is the original installation guide.

## Building on macOS (tested on Apple Silicon, macOS 14+)

The project requires **RGBDS 0.7.0** specifically. Versions 0.8.x and later break the build due to
incompatible changes to symbol assignment syntax (`EQU`/`SET` without `DEF`). RGBDS 1.0.x will not
work at all.

### 1. Install dependencies

```bash
brew install python3 libpng pkg-config bison
pip3 install pypng
```

### 2. Build RGBDS 0.7.0 from source

The Homebrew formula only provides the latest RGBDS release, so build 0.7.0 manually:

```bash
git clone --depth 1 --branch v0.7.0 https://github.com/gbdev/rgbds.git ~/rgbds-0.7.0
cd ~/rgbds-0.7.0
PATH="/opt/homebrew/opt/bison/bin:/opt/homebrew/bin:$PATH" \
  PKG_CONFIG_PATH="/opt/homebrew/lib/pkgconfig" \
  CXXFLAGS="-I/opt/homebrew/include" \
  LDFLAGS="-L/opt/homebrew/lib" \
  make -j$(sysctl -n hw.ncpu)
```

> **Don't clone into `/tmp`** — its entries can be owned by `root` on macOS, which makes the
> in-place `make` fail with `Permission denied`. Build under your home directory instead.

Optionally install the binaries system-wide:

```bash
cp ~/rgbds-0.7.0/rgbasm ~/rgbds-0.7.0/rgbfix \
   ~/rgbds-0.7.0/rgblink ~/rgbds-0.7.0/rgbgfx \
   /usr/local/bin/
```

Or use [**rgbenv**](https://github.com/gbdev/rgbenv) to manage multiple RGBDS versions and set
`0.7.0` in a `.rgbds-version` file at the project root.

### 3. Build the ROM

If you installed the 0.7.0 binaries system-wide:

```bash
make nodebug
```

Otherwise, point make at the built binaries:

```bash
make nodebug RGBDS="$HOME/rgbds-0.7.0/"
```

This produces `pokeprism_nodebug.gbc` (2 MB Game Boy Color ROM).

#### Tip: skip retyping `RGBDS=`

The Makefile reads `RGBDS` from the environment, so export it once in your shell profile
(`~/.zshrc` or `~/.bashrc`) and every build picks it up automatically:

```bash
export RGBDS="$HOME/rgbds-0.7.0/"
```

After that, plain `make nodebug` (and `make prism`, `make gbs`, …) just work.

The build prints a flood of harmless `-Wobsolete` deprecation warnings, which can bury real
errors. A handy shell alias to surface only the errors:

```bash
# build, showing only the actual errors
alias prism-errors='make nodebug 2>&1 | grep -E ": (error|fatal):|^make: \*\*\*"'
```

RGBDS formats errors as `file.asm(line): error: message`, so the pattern matches on `: error:`
rather than at line start. `make: ***` lines are included to catch build-system failures.