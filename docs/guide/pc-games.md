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

    Valve's own arm64 Steam client runs on the device. Windows games run through Proton (arm64 builds of Proton-CachyOS) and x86 Linux games through Steam's FEX tool.

-   :lucide-store:{ .lg .middle } __GOG and Epic__

    ---

    Your GOG and Epic libraries appear as their own tabs, installed or not. Games install and launch through the same Proton, and cloud saves sync before a game starts and after it exits.

-   :fontawesome-brands-xbox:{ .lg .middle } __Xbox Cloud Gaming__

    ---

    Game Pass's cloud catalogue streams in a browser, one tile per game. Nothing is installed.

</div>

**Signing in to GOG and Epic happens on your phone.** The device shows a QR code that opens the store's own sign-in page, so RetroForge never sees your password.

!!! note "Not every PC game runs"

    These are x86 games running on an Arm handheld. Many run well, some need a per-game fix, and games with anti-cheat that only supports x86 generally do not start.

## Streaming

The library's **Apps** tab holds the streaming apps and tools, so they stay out of All Games.

| App | Does |
|---|---|
| **Moonlight** | Streams games from a PC running Sunshine. |
| **PlayStation Remote Play** | Streams from your PS4 or PS5 with chiaki-ng. ++"Guide"+"Y"++ is the console's PS button. |
| **TV Commander** | A two-pane file manager, for moving games and files around on the device. |

### Play Together

Most retro multiplayer is local multiplayer. **Play Together** lets a friend join your game as player 2 from somewhere else:

- **Host** your session with Sunshine. Whatever is on your screen, any emulator or game, streams to your friend.
- **Join** a friend's session with Moonlight, from another RetroForge device, a phone or a PC.
