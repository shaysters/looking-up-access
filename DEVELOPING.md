# Developing Looking Up Access

The game is made with Godot 3.6 (64-bit). Its own scripts are encrypted; the mod doesn't touch them and only reads the running game.

## How it loads

`override.cfg` next to `luisoac.exe` is a standard Godot feature. It adds `LookingUpAccess/main.gd` as an autoload, so it starts with the game. The demo works the same way with its own copy.

## Files

- `mod/main.gd`: finds the open screen, room, popup and conversation each frame, reads changes, and handles the mod's keys.
- `mod/names*.gd`: names of buttons, spots, speakers and screens. One file each for the main game, The Relapse and The Recall.
- `mod/pictures*.gd`: descriptions, listed under the file name of the picture.
- `mod/settings.gd`: the in-game settings. `mod/speech.gd`: sends text to the speech bridge.
- `native/lookingup_speech.c`: a small GDNative library that passes text to `prism.dll` ([Prism](https://github.com/ethindp/prism)).
- `loadstone-packages` and `installer`: files for the [Loadstone](https://github.com/bradjrenshaw/loadstone) installer.

## Building

1. Put [godot-headers](https://github.com/godotengine/godot-headers) (branch 3.x) into `third_party/godot-headers`.
2. Run `native/build.bat`. It needs Visual Studio 2022 Build Tools with C++.
3. `sh scripts/install.sh` puts the mod into the Steam copy of the game, or into the folder you give it.
4. `sh scripts/package.sh` builds `dist/LookingUpAccess.zip`.

## Releasing

Set `VERSION` in `mod/main.gd`, update `CHANGELOG.md` and `changes-latest.md`, and follow the steps at the top of `.github/workflows/release.yml`.
