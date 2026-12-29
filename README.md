# Looking Up Access

Looking Up Access is a mod that makes Looking Up I See Only A Ceiling, the short psychological horror adventure by silver978, playable without sight. It reads all menus, dialogue and messages, names everything you can inspect, use or go to, and describes every picture: the rooms, the story scenes and the endings.

It speaks through NVDA, JAWS and other Windows screen readers, and falls back to Windows' built-in voices if no screen reader is running.

- Join the Discord to chat, get help or report problems: <https://discord.gg/KNDXhztGGK>
- Support shaysters on Patreon: <https://patreon.com/ShayMods626>

You can play the main game, both extra stories (The Relapse and The Recall) and the demo from start to finish, with every ending, the hidden calendars and Explore mode. The mod is new, and so far it has mostly been tested by Claude in silent runs, so if something goes wrong, please say so on the Discord. Controllers were only tested with simulated button presses, not by hand.

## Requirements

- Looking Up I See Only A Ceiling for Windows. On PC, the full game is sold on Steam: <https://store.steampowered.com/app/1742930/>.
- Or the free Windows demo, from Steam or from the developer's [itch.io page](https://silver978.itch.io/looking-up-i-see-only-a-ceiling). The itch.io demo works without Steam.
- A screen reader such as NVDA or JAWS (optional; without one, the mod uses Windows' built-in speech).

## Installing

1. Close the game if it's running.
2. Download **LookingUpAccessInstaller.exe** from the [latest release](https://github.com/shaysters/looking-up-access/releases/latest).
3. Run it. It finds the game by itself, from Steam, the itch app, Epic, GOG, the Xbox app or another store, and also if you unpacked it in your Downloads, Desktop or Documents folder or in a folder called Games. If you have both the full game and the demo, it lists both; each needs its own install. If you have a zip, such as the itch.io demo, unpack it first. If the installer doesn't find your copy, use the Browse button next to the game folder and choose the folder that contains `luisoac.exe`, or `luisoac_demo.exe` for the demo.
4. Choose **Install**.
5. Start the game as usual. You hear "Looking Up Access", its version, and "Press h for help".

If the installer won't start and mentions `VCRUNTIME140.dll`, install the [Microsoft Visual C++ Redistributable (x64)](https://aka.ms/vs/17/release/vc_redist.x64.exe) and try again.

### Updating and uninstalling

Close the game, run the installer you already have, and choose **Update**. It always gets the newest version by itself, so you don't need to download it again. Your saves and the mod's settings stay as they are. To uninstall, run the installer and choose **Uninstall**.

### Installing by hand

If you'd rather not use the installer, download **LookingUpAccess.zip** from the same release and extract it into the game folder, the one that contains `luisoac.exe`. On a default Steam install that's:

```
C:\Program Files (x86)\Steam\steamapps\common\Looking Up I See Only A Ceiling
```

The Steam demo's folder has the same name with ` DEMO` after it. For the itch.io demo, use the folder you unpacked it to. To uninstall a manual install, delete `override.cfg` and the folder `LookingUpAccess` from the game folder.

The mod doesn't change any of the game's own files, and uninstalling it leaves your saves alone.

## Playing

There is no walking around in this game. Each place is a picture with spots on it. When you arrive, you hear what the place looks like, and then the first spot.

- **Spots:** the arrow keys go through everything there, such as "Drawings on the wall, inspect" or "Bedroom, go". Enter uses the spot you're on.
- **Dialogue:** each line is read as it appears. The stranger's lines start with "Stranger" when the speaker changes. Enter goes on.
- **Descriptions:** a place is described in full the first time, and in a few words when you come back. Press l for the full description at any time.
- **What to do next:** the game highlights important words in some lines. Press g to hear the last of those lines again.

The game saves at checkpoints, which are read out when you reach them.

### The Relapse

The Relapse is a paid extra story. It opens after you use the front door three times in Explore mode, and then starts from the main menu.

- **Chases:** when you hear "Act quick!" and the seconds left, you're placed on the right spot by itself in each new place, so usually you only need Enter. The spot is named first and the picture comes after it.
- **The wall press:** go to "Under the press" and wait. You hear "Up" and "Down" as it moves. Press Enter right after "Up".
- **Hidden calendars:** ten small calendars are half hidden in the pictures. They're in the list of spots like everything else.

### The Recall

The Recall is a free extra story. It starts from the main menu.

- **Look at everything:** near the end you're asked whether you remember something from the house exactly as it's shown to you. The rooms and the question are described with the same details, so listen closely, and press l to hear a place in full again. Once you leave the house, you can't go back.
- **Answering:** choose the tape Yes or the tape No.

### The demo

The demo is very short: it goes from waking up to the kitchen. In the kitchen, whatever you use tells you that the demo ends here. You can still walk around after that. To leave, press Escape and choose Main Menu.

## Keys

| Key | What it does |
|---|---|
| Arrow keys | Go through the spots, or the menu. On a volume button, Left and Right change the volume. |
| Enter | Use the spot, or go on in dialogue. |
| Home and End | First and last. You never need them, so small keyboards are fine. |
| l | Describe the picture. |
| r | Repeat. |
| i | What you carry. |
| g | Repeat the last line with highlighted words. |
| t | Time left, when a timer is running. |
| m | Open or close the mod's settings. |
| h | Hear the list of keys. |
| Escape | Pause, or go back in the menus. The game can't be paused in chases and dialogue, but m stops it there too. |

### Controller

The names are those of Xbox and PlayStation controllers.

| Button | What it does |
|---|---|
| Control pad or left stick | Go through the spots, or the menu. |
| A or cross | Use the spot, or go on in dialogue. |
| Y or triangle | Describe the picture. |
| L1 | Repeat. |
| R1 | Repeat the last line with highlighted words. |
| L2 | What you carry. |
| R2 | Time left, when a timer is running. |
| Select, View or Create | Open or close the mod's settings. In the settings, A also changes a setting. |
| Start or Options | Pause. |
| B or circle | Go back in the menus and the settings. |
| Press the right stick | Hear the list of buttons. |

X and moving the right stick control the game's own cursor. You never need them.

## Settings

Press m to open the settings. The game is paused meanwhile.

- Up and Down: choose a setting.
- Left and Right: change it.
- Escape: close the list.

- **Picture descriptions:** in full the first time, then short; always in full; or only with the l key.
- **Time limits:** normal, double time, or no time limit. It also slows the wall press in The Relapse. The big choice near the end of The Relapse always moves on after a while, because waiting there leads to one of the endings.
- **Position in lists:** on or off.
- **What a spot does, such as inspect or go:** on or off.
- **Who is speaking:** on or off.

## Languages

The game's own text is read in the language the game is set to. The mod's own words, such as descriptions and names of spots, are in English for now.

## Troubleshooting

- **No speech at all:** make sure `override.cfg` and the folder `LookingUpAccess` are in the same folder as `luisoac.exe` (`luisoac_demo.exe` for the demo). Then start the game again. If you start the game with your own shortcut, script or another launcher, it must use the game's folder as its start folder ("Start in"). Otherwise the game runs without the mod. Steam, the installer and opening the game's file itself do this correctly.
- **The Relapse or The Recall isn't in the menu:** they're separate downloads in Steam, and The Relapse also has to be opened in Explore mode first (see above).

The full game writes a log that helps with problems. If something goes wrong, include it when you report it. Paste this into the Run box (Windows+r) to open its folder:

```
%APPDATA%\luisoac\logs
```

To report a problem or suggest something, ask on the Discord or open an issue on the [GitHub page](https://github.com/shaysters/looking-up-access/issues).

## Credits

This project was developed by [Shaysters](https://github.com/shaysters) with Claude Code, Anthropic's AI coding assistant, which wrote the code and the descriptions.

Speech is provided by [Prism](https://github.com/ethindp/prism) by Ethin Probst, under the MPL-2.0 license. The speech bridge is built with the [Godot Engine](https://github.com/godotengine/godot-headers) headers, under the MIT license. The license files are in `LookingUpAccess\licenses`.

The installer is built with [Loadstone](https://github.com/bradjrenshaw/loadstone) by [Bradley Renshaw](https://github.com/bradjrenshaw).

Looking Up I See Only A Ceiling is made by silver978, saineko08 and Moriko, and published by IndieArk. This mod isn't affiliated with or endorsed by them, and contains none of the game's files.

The mod is under the [MIT license](https://github.com/shaysters/looking-up-access/blob/main/LICENSE): you may use, change and share it, as long as the copyright notice and the license stay with it. Parts made by other people, such as Prism, keep their own licenses.

## For developers

How the mod works and how to build it is in [DEVELOPING.md](https://github.com/shaysters/looking-up-access/blob/main/DEVELOPING.md).
