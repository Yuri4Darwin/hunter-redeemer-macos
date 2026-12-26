# Apple Silicon build

Experimental native arm64 port using SDL3, Core Audio and Vulkan through MoltenVK. Tested locally on an M1 with the PAL disc. You need your own disc image each time you play. Keep the executable, generated C++ and disc files private.

## Build

Install Xcode Command Line Tools and Homebrew first. Run these commands from a checkout of the `macos-arm64` branch.

```sh
brew install cmake ninja sdl3 molten-vk
./scripts/build_macos.sh "/path/to/your.iso"
```

The first build downloads source dependencies through CMake. The script extracts only the XBE, checks its identity and builds a locally signed app. The default output is `../Hunter Redeemer/Hunter Redeemer.app`. Set `HR_BUILD_DIR`, `HR_APP_DIR` or `HR_JOBS` to change the build directory, output directory or parallel job count. Use a separate checkout and build directory for each edition.

| Edition | XBE SHA-1 | Entry | Config |
| --- | --- | --- | --- |
| PAL | `525a4148a80ade2caceae903883a1822c1518aec` | `0xE488A` | `game_pal.toml` |
| USA (untested on macOS) | `2a63ac32ed2343d4e33219b27131685f55dbd92d` | `0xE4260` | `game.toml` |

## Run

Open the app in Finder. Keep the entire output folder together in a writable location. The game reads the ISO path from `game_path.txt` and stores saves under `hdd`. If you move the ISO, update the path. Keep the Homebrew libraries installed. The default is a 960 × 540 window with shader sharing off. Use F1 for settings and F11 for fullscreen.

Enter sends Start, Space confirms and Q goes back. Use WASD to move. The [main README](../README.md) lists the controls.

## Scope

The PAL configuration uses a separate XDK symbol map and online build ID. It maps camera, movie, swap, audio timing, player tracking and memory card hooks. It leaves the original PAL routines in place for other US-specific overrides, including aim adjustments and DLC. Some options therefore have no effect on PAL. Restart to pick up texture pack changes. Online play, real controllers, save compatibility and the full campaign have not been verified.
