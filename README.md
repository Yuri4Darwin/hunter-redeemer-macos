# Hunter: The Reckoning – Redeemer on macOS (BETA - still testing)

This fork takes the original Xbox version of *Redeemer* and builds a native arm64 app for Apple Silicon. You’ll need your own disc image and a Mac with a bit of time to spare for the first build.

The recompilation happens locally. The build script extracts `default.xbe`, checks which release you have, then turns the Xbox code into C++ and compiles it for your Mac. **Keep the ISO around.** The game still streams levels, movies and audio from it.

On an M1 with the PAL disc, we got through the intro, picked a hunter and played the first level. The script recognizes the US release too, but we haven’t tested it on macOS. You can [check your XBE revision](docs/MACOS.md) before you build.

## Build it

You’ll need the Xcode Command Line Tools and [Homebrew](https://brew.sh/). Open Terminal and run the commands below. Swap in the path to your disc image on the last line.

```sh
brew install cmake ninja sdl3 molten-vk
git clone https://github.com/Yuri4Darwin/hunter-redeemer-macos.git
cd hunter-redeemer-macos
./scripts/build_macos.sh "$HOME/Downloads/Hunter.iso"
```

CMake downloads the build dependencies on the first run. The script signs the app locally and prints its path when it’s done. With the default settings, you’ll find it one directory up from the checkout, in `Hunter Redeemer/Hunter Redeemer.app`.

The app uses SDL3 for windowing and input, and Core Audio for sound. MoltenVK translates the renderer’s Vulkan calls to Metal. Keep SDL3 and MoltenVK installed after the build.

## Start a game

Double-click the app in Finder. It opens in a 960 × 540 window with shader sharing off. Press Return at the title screen, then Space to pick **New Game**.

| Xbox input or action | Keyboard or mouse |
| --- | --- |
| Start / Back | Return / Tab |
| A / B | Space / Q or Backspace |
| X / Y | E / R |
| Move | W, A, S, D |
| Aim | Mouse or arrow keys |
| Left / right trigger | Right / left mouse button |
| D-pad | I, K, J, L |
| Settings | F1 |
| Fullscreen | F11 or Option + Return |

The game writes to the folder next to the app. Keep that folder writable and move it as a unit. Back up `hdd/` for your saves. If you move the ISO, put its new absolute path in `game_path.txt`. You can edit preferences in `settings.toml` or press F1 in game.

## Getting sound with a black window?

Early builds could render frames and play the intro while the actual window stayed black. The fix was to let SDL attach the Metal view to the Cocoa window on the main thread.

If you’re running one of those builds, quit the game. From your checkout on the `macos-arm64` branch, pull the fix and rebuild with the same ISO.

```sh
git pull --ff-only
./scripts/build_macos.sh "$HOME/Downloads/Hunter.iso"
```

Launch the app at the path the script prints. Rebuilding in the same output folder keeps your settings and saves.

Still seeing black? Open `logs/hunter_redeemer.log` beside the app. Look for `Game:` to see which disc loaded, then check the `vulkan:` lines for the GPU name and any errors. If you report a bug, include those lines, your Mac model, macOS version, disc edition and whether you hear sound. Strip personal paths from the log first.

## What’s still untested
I didnt played through the whole campaign or checked online play, physical controllers or saves across editions. Some aim and DLC settings rely on US-specific hooks and won’t do anything on PAL. If you change a texture pack, restart the app to pick up the edits.

## Credits

High Voltage Software developed the original game. Vivendi published it in 2003. This unofficial fork builds on [dalves408’s recompilation](https://github.com/dalves408/hunter-redeemer-recomp) and the [Xbox XBE Recomp SDK](https://github.com/TGP482/XboxXBE-Recomp). It’s independent of the publishers.

For the Windows installer and other platforms, see the [upstream README](https://github.com/dalves408/hunter-redeemer-recomp/blob/main/README.md). Please keep your disc image, extracted XBE, generated C++ and compiled app private.
