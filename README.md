# Hunter: The Reckoning – Redeemer for Apple Silicon

This fork builds the 2003 Xbox game as a native arm64 app for macOS. It uses SDL3 for the window and input, Core Audio for sound, and MoltenVK to run the Vulkan renderer on Metal.

**You need your own Xbox disc image.** The build reads `default.xbe` from the image and recompiles it on your Mac. Keep the image after the build. The game reads levels, movies and sound from it every time you play.

We tested the PAL edition on an Apple M1 through the opening movies, character selection and the first level. The build script also recognizes the US edition, which is still untested on macOS. See [disc identifiers and build options](docs/MACOS.md) for the exact revisions.

## Build the app

Install the Xcode Command Line Tools and [Homebrew](https://brew.sh/) on your Mac. Then open Terminal and run the following commands. Replace the last argument with the path to your ISO.

```sh
brew install cmake ninja sdl3 molten-vk
git clone --branch macos-arm64 https://github.com/Yuri4Darwin/hunter-redeemer-recomp.git
cd hunter-redeemer-recomp
./scripts/build_macos.sh "$HOME/Downloads/Hunter.iso"
```

The first build downloads the compiler dependencies and generates C++ from your copy of the game. When it finishes, the script prints the path to the locally signed app. By default, the `Hunter Redeemer` folder sits beside the repository.

## Play

Open `Hunter Redeemer.app` in Finder. The game starts in a 960 × 540 window with shader sharing off. Press Return at the title screen, then Space to select New Game.

| Action | Keyboard or mouse |
| --- | --- |
| Start / Back | Return / Tab |
| Confirm / Cancel | Space / Q or Backspace |
| Move | W, A, S, D |
| Aim | Mouse or arrow keys |
| Left / right trigger | Right / left mouse button |
| X / Y | E / R |
| D-pad | I, K, J, L |
| Settings | F1 |
| Toggle fullscreen | F11 or Option + Return |

Keep the app in a writable folder with its companion files. If you move the ISO, put its new absolute path in `game_path.txt`. Your preferences live in `settings.toml`. Back up the `hdd` folder to keep your saves.

## Updating an older build

An early macOS build could play the intro while the window stayed black. SDL now creates the Metal view on the main thread. If you built that version, quit the game and run these commands from the repository on the `macos-arm64` branch, using the same ISO as before.

```sh
git pull --ff-only
./scripts/build_macos.sh "$HOME/Downloads/Hunter.iso"
```

Open the app at the path printed by the script. Rebuilding in the same output folder preserves your existing settings and saves.

If the window still stays black, check `logs/hunter_redeemer.log` beside the app. The `Game:` line identifies the disc the app opened. The `vulkan:` lines identify the GPU and report graphics errors. When reporting a problem, include your Mac model, macOS version, disc edition and whether you hear sound. Remove personal paths from log excerpts.

## Known limits

Some aim and DLC options depend on code specific to the US release and have no effect on PAL. Restart the app after changing a texture pack. We haven't verified the full campaign, online play, physical controllers or save compatibility between editions.

## Credits

This unofficial port builds on [dalves408’s Hunter Redeemer recompilation](https://github.com/dalves408/hunter-redeemer-recomp) and the [Xbox XBE Recomp SDK](https://github.com/TGP482/XboxXBE-Recomp). High Voltage Software developed the original game, published by Vivendi in 2003. This project has no affiliation with the publishers.

For the Windows installer and other platforms, see the [upstream README](https://github.com/dalves408/hunter-redeemer-recomp/blob/main/README.md). Keep your ISO, extracted executable, generated code and compiled app private.
