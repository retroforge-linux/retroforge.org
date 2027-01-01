---
title: PC games and streaming
description: Steam, GOG, Epic and Xbox Cloud Gaming, and streaming with Moonlight, Remote Play and Play Together.
---

# PC games and streaming

RetroForge is built for emulation, but it plays more than ROMs. PC games and streaming apps sit in the same library, beside your systems.

## PC games

<div class="grid cards" markdown>

-   :fontawesome-brands-steam:{ .lg .middle } __Steam__

    ---

    Your Steam library, installed, updated and launched without the Steam client running. Windows games run through Proton (arm64 builds of Proton-CachyOS), x86 Linux games through Steam's FEX tool, and Steam Cloud saves sync around each game.

-   :lucide-store:{ .lg .middle } __GOG and Epic__

    ---

    Your GOG and Epic libraries appear as their own tabs, installed or not. Games install and launch through the same Proton, and cloud saves sync before a game starts and after it exits.

-   :fontawesome-brands-xbox:{ .lg .middle } __Xbox Cloud Gaming__

    ---

    Game Pass's cloud catalogue streams in a browser, one tile per game. Nothing is installed.

</div>

**Signing in happens on your phone.** Sign in to Steam, GOG and Epic from **Settings › Stores**. The device shows a QR code that opens the store's own sign-in, so RetroForge never sees your password.

**First launches set themselves up.** A GOG or Epic game's first launch installs what the store's own client would: GOG's runtimes and install scripts, or Epic's prerequisites. A failure there never stops the game.

**Steam without the client.** Steam games install the build Steam itself would pick, and start straight from the library with no Steam client in the background. Steam games update in the background and stop for a game you start. Valve's full client still opens when you need its own interface. A game's **Build** setting switches between its Windows and Linux builds where it has both.

**Controllers.** Steam, GOG and Epic games see your handheld's controls as an Xbox 360 pad, which nearly every PC game understands. **Game settings › Controller** sets each game's pad on its own, from the full list (including a DualSense, for games that want PlayStation prompts or motion controls), and works over a running game too. A change in game reaches the game at once, though some games need a restart to notice. The same page holds:

- **Gyro aiming.** On boards with a motion sensor, the gyro can drive the right stick, the left stick or the mouse, always or only while you hold a back button. A tilt mode holds the stick where you point the handheld. It is off by default.
- **Button remapping** for that game.

The pad goes back to its own type when the game stops. Emulators keep the DualSense Edge.

**Graphics & compatibility.** Each PC game's settings page has options that are off by default:

- **Upscaler:** runs Qualcomm's SGSR 2 in place of the game's own FSR, DLSS or XeSS.
- **Multithreaded PhysX:** spreads a Windows game's 32-bit PhysX effects across several CPU cores. It comes on by itself for games known to need it, such as Batman: Arkham Asylum.

The **Upscaling** setting for the whole screen also offers Qualcomm's SGSR, beside the display's own scaling and FSR.

**Typing in games.** When a Steam game asks for a keyboard, RetroForge's on-screen keyboard opens, with a box showing what you type.

**Downloads.** **Main menu › Downloads** shows what is installing and waiting, with pause, resume and cancel, Steam's background updates with **Update now** and **Stop**, and what has finished. A Steam, GOG or Epic game that will not fit is refused before anything downloads, with how much space it needs and how much is free, and Finished keeps the reason.

!!! note "Not every PC game runs"

    These are x86 games running on an Arm handheld. Many run well, some need a per-game fix, and games with anti-cheat that only supports x86 generally do not start. A Steam game with VAC, Easy Anti-Cheat or BattlEye warns you before its first start that your account could be banned, and starts only once you agree.

## Streaming

The library's **Apps** tab holds the streaming apps and tools, so they stay out of All Games.

| App | Does |
|---|---|
| **Moonlight** | Streams games from a PC running Sunshine. |
| **Steam Link** | Streams games from a PC running Steam. Install it from **Main menu › Apps**, and it opens from **Main menu › Steam Link**. |
| **PlayStation Remote Play** | Streams from your PS4 or PS5 with chiaki-ng. ++"Guide"+"Y"++ is the console's PS button. |
| **TV Commander** | A two-pane file manager, for moving games and files around on the device. |

### Play Together

Most retro multiplayer is local multiplayer. **Play Together** lets a friend join your game as player 2 from somewhere else:

- **Host** your session with Sunshine. Whatever is on your screen, any emulator or game, streams to your friend.
- **Join** a friend's session with Moonlight, from another RetroForge device, a phone or a PC.
