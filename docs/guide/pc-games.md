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

**Steam without the client.** Steam games install the build Steam itself would pick, and start straight from the library with no Steam client in the background. Steam games update in the background and stop for a game you start. Valve's full client still opens when you need its own interface. A game's **Build** setting switches between its Windows and Linux builds where it has both.

**Controllers.** RetroForge presents your handheld's controls to games as a DualSense Edge, so games show PlayStation button prompts. On boards with a motion sensor, games that support DualSense motion controls can use it. If a Steam or store game works better with an Xbox controller, change it in the game's **Game settings › Controller**.

**Downloads.** **Main menu › Downloads** shows what is installing and waiting, with pause, resume and cancel, Steam's background updates with **Update now** and **Stop**, and what has finished.

!!! note "Not every PC game runs"

    These are x86 games running on an Arm handheld. Many run well, some need a per-game fix, and games with anti-cheat that only supports x86 generally do not start.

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
