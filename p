From 31bcc3367294818942d9dafdcb0ddc0d9503aa94 Mon Sep 17 00:00:00 2001
From: spycat88 <spycat88@users.noreply.github.com>
Date: Sun, 13 Dec 2026 15:31:01 +0000
Subject: [PATCH] Update the site with os-build's changes since November
 
- Emulators: the Arqulation standalones (arqGBA, arqSNES, arqN64,
  arqGEN) replace RetroArch; Saturn through Ymir and Switch through Eden;
  emulators installed from Main menu > Apps; SD card ROMs on internal
  installs; RetroAchievements
- Hotkeys: the Arqulation emulators, Ymir, Eden and Remote Play
- New PC games and streaming page: Steam, GOG, Epic, Xbox Cloud Gaming,
  Moonlight, Remote Play, TV Commander and Play Together
- Devices: Odin 3 Portal, Pocket S Mini, Pocket MICRO 2, Retroid Pocket
  Duo and Duo Lite Plus (SM7750), Retroid Pocket Classic 6, with notes
- Installation, updates, requirements and FAQ: OpenABL Device model,
  internal install details, three boot tries, usage data, card size
- Developers: deckard base, BLS boot instead of GRUB, partition table,
  repository layout, make targets, source mirror and release tags
- Home and About: new feature cards and acknowledgements
---
 docs/about.md                     | 12 +++++--
 docs/developers/adding-a-board.md |  2 +-
 docs/developers/building.md       | 31 +++++++++++++++--
 docs/developers/index.md          | 46 ++++++++++++++++++--------
 docs/devices/index.md             | 21 ++++++++++++
 docs/guide/emulators.md           | 45 +++++++++++++++++--------
 docs/guide/faq.md                 | 16 +++++++++
 docs/guide/hotkeys.md             | 17 ++++++++--
 docs/guide/index.md               |  4 +++
 docs/guide/installation.md        | 19 +++++++++--
 docs/guide/pc-games.md            | 55 +++++++++++++++++++++++++++++++
 docs/guide/requirements.md        |  2 +-
 docs/guide/updates.md             |  4 ++-
 docs/index.md                     | 20 ++++++++++-
 zensical.toml                     |  1 +
 15 files changed, 252 insertions(+), 43 deletions(-)
 create mode 100644 docs/guide/pc-games.md
 
diff --git a/docs/about.md b/docs/about.md
index 274a3e1..22d4c73 100644
--- a/docs/about.md
+++ b/docs/about.md
@@ -5,7 +5,7 @@ description: Acknowledgements and licensing for RetroForge.
 
 # About
 
-RetroForge is an immutable, A/B-updatable aarch64 Linux distribution for Qualcomm Snapdragon handhelds, built on SteamOS 3 "Holo" packages and focused entirely on retro emulation.
+RetroForge is an immutable, A/B-updatable aarch64 Linux distribution for Qualcomm Snapdragon handhelds, built on Valve's Steam Frame aarch64 Arch Linux port and focused on retro emulation.
 
 ## Acknowledgements
 
@@ -23,11 +23,17 @@ RetroForge stands on the work of others.
 **[OpenABL](https://github.com/OpenHandheldCollective/OpenABL/)**
 :   OpenABL is the foundation everything here stands on. These handhelds ship an Android bootloader that will not load an ordinary Linux boot flow, and solving that gates every other problem.
 
+**[Arqulation](https://github.com/Arqulation)**
+:   Magnominus's arqGBA, arqSNES, arqN64 and arqGEN, the standalone emulators that run RetroForge's Game Boy, SNES, N64 and Mega Drive games.
+
+**Armada**
+:   The boot splash's design derives from Armada's, and the Retroid Pocket Duo's port leans on its work for that board.
+
 **And more**
-:   Batocera and Armada. Valve and Collabora, whose aarch64 Arch port RetroForge builds on, and the Mesa, gamescope, InputPlumber and RAUC projects.
+:   Batocera. Valve and Collabora, whose aarch64 Arch port RetroForge builds on and whose arm64 Steam client and FEX tool it runs. The Mesa, gamescope, InputPlumber, OpenGamepadUI, RAUC, FEX, Proton-CachyOS, Sunshine, Moonlight and PortMaster projects, and the authors of every emulator in the catalogue.
 
 ## Licence
 
-RetroForge's own code is **GPL-2.0-or-later**. Third-party material keeps its own licence: kernel patches are GPL-2.0-only and GRUB patches GPL-3.0-or-later.
+RetroForge's own code is **GPL-2.0-or-later**. Third-party material keeps its own licence: kernel patches are GPL-2.0-only, and each package patch carries the licence of the project it patches.
 
 Proprietary Qualcomm firmware is never committed to RetroForge's source. It is fetched from pinned, checksummed sources at build time.
diff --git a/docs/developers/adding-a-board.md b/docs/developers/adding-a-board.md
index d56a6f7..78f80e8 100644
--- a/docs/developers/adding-a-board.md
+++ b/docs/developers/adding-a-board.md
@@ -8,7 +8,7 @@ description: The data a new handheld needs to boot RetroForge.
 A new board takes three pieces of data, all discovered automatically by the build:
 
 1. **A device tree** under `kernel/dts/qcom/`.
-2. **A device profile** under `rootfs/overlay/usr/lib/retroforge/devices/`, plus its `model` case in `device-env`.
+2. **A device profile** under `rootfs/overlay/usr/lib/retroforge/devices/`, plus its `model` case in `device-env` and its row in `boot/boards.map`.
 3. **An InputPlumber config**, if the gamepad is not already covered by an existing one.
 
 An unmatched board falls through to `defaults.conf` and still boots, so you can bring a device up step by step.
diff --git a/docs/developers/building.md b/docs/developers/building.md
index 338f6d4..a82c66d 100644
--- a/docs/developers/building.md
+++ b/docs/developers/building.md
@@ -15,9 +15,12 @@ Everything goes through the top-level `Makefile`, which wires the per-stage scri
 
 ```sh
 make help      # every target and knob
-make sdcard    # full image -> out/images/sdcard.img
-make kernel    # Image + dtbs + modules
-make test      # offline suites: no build, no container, no root, no device
+make sdcard       # full image -> out/images/sdcard.img.gz
+make kernel       # vmlinuz.efi + dtbs + modules
+make overlay      # the from-source packages in packages/ -> a local pacman repo
+make bundle       # a RAUC update bundle (PKIDIR= to sign for real)
+make test         # offline suites: no build, no container, no root, no device
+make verify-lock  # the lock's retroforge rows against packages/ (seconds, offline)
 ```
 
 ## Developer builds
@@ -33,3 +36,25 @@ set -a; . ./dev.env; set +a
 !!! tip
 
     A bare `make` after a dev build flips the mode and rebuilds the other one. Source `dev.env` in every shell you build from.
+
+## Pinned sources
+
+Every download the build makes is pinned by hash and read first from [retroforge-linux/source-mirror](https://github.com/retroforge-linux/source-mirror), so one upstream host going down does not stop a build.
+
+Changing anything under `packages/<pkg>/` moves that package's row in `rootfs/manifest.lock`. Run this before every commit:
+
+```sh
+bash packages/verify-lock-rows.sh
+```
+
+## Releases
+
+Releases are cut by CI:
+
+| Tag | Publishes |
+|---|---|
+| `image/vX.Y.Z` | A new SD card image on GitHub Releases |
+| `ota/vX.Y.Z` | An update on the Stable channel |
+| `ota/vX.Y.Z-beta.N` | An update on the Beta channel |
+
+`main` is published to the Nightly channel every night.
diff --git a/docs/developers/index.md b/docs/developers/index.md
index 0d6a8ef..f8a2fa2 100644
--- a/docs/developers/index.md
+++ b/docs/developers/index.md
@@ -5,24 +5,37 @@ description: How RetroForge is put together.
 
 # Developers
 
-RetroForge is an immutable, A/B-updatable aarch64 Linux distribution built on SteamOS 3 "Holo" packages, for Qualcomm mobile silicon: **SM4450, SM6115, SM8250, SM8550, SM8650 and SM8750**.
+RetroForge is an immutable, A/B-updatable aarch64 Linux distribution for Qualcomm mobile silicon: **SM4450, SM6115, SM7750, SM8250, SM8550, SM8650 and SM8750**. It is built on Valve's Steam Frame ("deckard") aarch64 Arch Linux port, pinned to a snapshot.
 
-- The root is **read-only**, bootstrapped from packages into a sealed Btrfs image.
-- Updates are **RAUC bundles** installed to the inactive slot, behind a custom `retroforge-bootctl` bootloader backend.
-- The build is **unified**: one image for every supported SoC, and one kernel carrying the union of drivers and device trees.
-- There is no Steam client, no x86 emulation and no Android container.
+- The root is **read-only**, bootstrapped from a locked package closure into a sealed, zstd-compressed Btrfs image. `/etc` is an overlay on the per-slot `/var`, and `/home` is shared.
+- Updates are signed **RAUC bundles** installed to the inactive slot and published to `ota.retroforge.org`.
+- The build is **unified**: one image for every supported SoC, and one mainline-based kernel carrying the union of drivers and device trees.
+- Valve's arm64 Steam client, Proton and Steam's FEX tool run on it. There is no Android container.
 
 ## Boot flow
 
+There is no second-stage bootloader. OpenABL reads Boot Loader Specification entries directly: one entry per slot, on that slot's own boot partition. The ESP's `loader.conf` names the primary slot, each entry counts three tries before OpenABL falls back to the other slot, and OpenABL loads the DTB of its **Device model** setting.
+
 ```mermaid
 flowchart LR
   XBL[XBL] --> ABL[OpenABL]
-  ABL --> ESP[ESP GRUB<br/>picks slot A or B]
-  ESP --> S2[Slot GRUB<br/>picks the board]
-  S2 --> K[Unified kernel<br/>+ board DTB]
+  ABL --> E[BLS entry<br/>slot A or B, three tries]
+  E --> K[Unified kernel<br/>+ Device model DTB]
   K --> R[Read-only root]
 ```
 
+## Partitions
+
+The card carries eight partitions, mirroring SteamOS's layout:
+
+| # | Partition | Size | Holds |
+|---|---|---|---|
+| 1 | `esp` | 128M | `loader.conf`: the primary slot |
+| 2-3 | `boot-a`, `boot-b` | 128M each | Each slot's boot entries, kernel, initramfs and DTBs |
+| 4-5 | `rootfs-a`, `rootfs-b` | 2G each | The read-only Btrfs root |
+| 6-7 | `var-a`, `var-b` | 256M each | Per-slot `/var`, and `/etc`'s overlay |
+| 8 | `home` | the rest | The player's home: ROMs, BIOS, saves, emulators, Steam |
+
 ## Source layout
 
 The build lives in the `os-build` repository. Its tree follows the order a build happens in: assemble a root, lay it onto a disk, ship it to a device.
@@ -30,15 +43,20 @@ The build lives in the `os-build` repository. Its tree follows the order a build
 | Path | Purpose |
 |---|---|
 | `rootfs/` | What is inside a root: the package closure, the bootstrap, and the seal, trim and guard steps |
-| `rootfs/overlay/` | Files injected into every root, mirroring the device's filesystem |
+| `rootfs/overlay/` | Files injected into every root, mirroring the device's filesystem: services, device profiles, the emulator catalogue, the Steam and store glue |
+| `rootfs/conf/` | The declarative inputs: `pacman.conf`, `os-release`, `trim.list`, `seal.list` |
 | `image/` | Turning a root into partitions: the A/B layout, initramfs and SD card assembler |
-| `ota/` | Signed RAUC bundles and their publishing |
+| `boot/` | UEFI boot: the board table and the common kernel command line every Boot Loader Specification entry is written from |
+| `ota/` | Signed RAUC bundles, the update channels and their publishing |
 | `installer/` | The internal-storage installer |
-| `packages/` | PKGBUILDs for what RetroForge patches or version-bumps |
-| `kernel/` | The unified kernel: config fragments, patches and device trees |
-| `firmware/` | Fetch-and-verify recipes for vendor firmware |
-| `boot/` | UEFI boot: the ESP GRUB and per-slot configs |
+| `packages/` | PKGBUILDs, source pins and patches for what RetroForge patches or version-bumps (OpenGamepadUI, gamescope, Mesa, InputPlumber, Sunshine, ...) |
+| `kernel/` | The unified kernel: source pin, config fragments, patches and device trees |
+| `firmware/` | Fetch-and-verify recipes for open and vendor firmware |
+| `apps/` | RetroForge's own programs: the OpenGamepadUI plugin, the boot splash and PortMaster's gamepad interposer |
+| `insights-server/` | The server and stats page behind the anonymous usage report. Not part of the image |
+| `mirror/`, `tools/` | The source-mirror lock, and developer tools |
 | `tests/` | The offline test suites |
+| `build/` | Where the build itself is pinned: the cross-compile `Dockerfile`, the builder digest and the repo snapshot |
 
 <div class="grid cards" markdown>
 
diff --git a/docs/devices/index.md b/docs/devices/index.md
index dfbb202..ddba248 100644
--- a/docs/devices/index.md
+++ b/docs/devices/index.md
@@ -10,6 +10,7 @@ One image serves every device below. The running system identifies the board and
 ## Snapdragon 8 Elite (SM8750)
 
 - AYN Odin 3
+- AYN Odin 3 Portal
 - KONKR Pocket FIT Elite
 
 ## Snapdragon 8 Gen 3 (SM8650)
@@ -25,6 +26,7 @@ One image serves every device below. The running system identifies the board and
 - AYANEO Pocket EVO
 - AYANEO Pocket S 1K
 - AYANEO Pocket S 2K
+- AYANEO Pocket S Mini
 - AYN Odin 2
 - AYN Odin 2 Mini
 - AYN Odin 2 Portal
@@ -32,8 +34,18 @@ One image serves every device below. The running system identifies the board and
 - Retroid Pocket 6
 - Retroid Pocket Nova
 
+## Dragonwing Q-7790 (SM7750)
+
+- Retroid Pocket Duo
+- Retroid Pocket Duo Lite Plus
+
+!!! note "The newest port"
+
+    The Retroid Pocket Duo is still being brought up. Its panels, sound, Wi-Fi, Bluetooth, rumble and suspend are under active work.
+
 ## Snapdragon 865 (SM8250)
 
+- AYANEO Pocket MICRO 2
 - AYN Thor Lite
 - MANGMI Air Y Pro
 - MANGMI Pocket Max
@@ -41,6 +53,10 @@ One image serves every device below. The running system identifies the board and
 - Retroid Pocket Flip 2
 - Retroid Pocket Mini / Mini V2
 
+!!! info "No auto-rotation"
+
+    The sensor DSP firmware for the Snapdragon 865 is not available as open source, so these boards have no accelerometer and no auto-rotation.
+
 ## Snapdragon 662 (SM6115)
 
 - MANGMI Air X
@@ -50,6 +66,11 @@ One image serves every device below. The running system identifies the board and
 
 - Anbernic RG 55G1
 - Retroid Pocket Classic
+- Retroid Pocket Classic 6
+
+!!! warning "A port in progress"
+
+    The Snapdragon 4 Gen 2 boards came over from ROCKNIX and have not yet been booted on a RetroForge build.
 
 ## Is my device missing?
 
diff --git a/docs/guide/emulators.md b/docs/guide/emulators.md
index 818b333..b89679a 100644
--- a/docs/guide/emulators.md
+++ b/docs/guide/emulators.md
@@ -7,6 +7,8 @@ description: Which emulator runs each system, where its games go, and which BIOS
 
 Which emulator runs each system, where to put its games, and which BIOS or firmware files it needs.
 
+Emulators are installed on demand from **Main menu › Apps**. Each one is downloaded, checked, and kept in your home, so it can be updated or rolled back on its own without a system update.
+
 <div class="grid cards" markdown>
 
 -   :lucide-folder-open:{ .lg .middle } __`~/roms/<system>/`__
@@ -29,23 +31,25 @@ In the tables below, a BIOS is:
 - **Optional** if games run on a built-in replacement without it.
 - **None** if the emulator needs nothing.
 
-## RetroArch
+## Arqulation
 
-Libretro cores, installed with RetroArch.
+The Arqulation standalone emulators by Magnominus: fast, lightweight frontends built for these handhelds, each around its own core.
 
-| System | ROM folder | File types | BIOS in `~/bios` |
-|---|---|---|---|
-| Game Boy<br><small>armGBA core</small> | `~/roms/gb`{ style="white-space: nowrap" } | `gb` `zip` `7z` | Optional<br>`gb_bios.bin` |
-| Game Boy Color<br><small>armGBA core</small> | `~/roms/gbc`{ style="white-space: nowrap" } | `gbc` `gb` `zip` `7z` | Optional<br>`gbc_bios.bin` |
-| Game Boy Advance<br><small>armGBA core</small> | `~/roms/gba`{ style="white-space: nowrap" } | `gba` `zip` `7z` | Optional<br>`gba_bios.bin` |
-| Super Nintendo<br><small>Snes9x core</small> | `~/roms/snes`{ style="white-space: nowrap" } | `sfc` `smc` `zip` | None |
-| Nintendo 64<br><small>armN64 core (HLE)</small> | `~/roms/n64`{ style="white-space: nowrap" } | `z64` `n64` `v64` `zip` `7z` | None[^n64] |
-| Mega Drive<br><small>Genesis Plus GX core</small> | `~/roms/md`{ style="white-space: nowrap" } | `md` `gen` `bin` `zip` | None |
-| Mega CD<br><small>Genesis Plus GX core</small> | `~/roms/segacd`{ style="white-space: nowrap" } | `chd` `cue` | **Required**<br>`bios_CD_U.bin`, `bios_CD_E.bin` or `bios_CD_J.bin` |
+| System | Emulator | ROM folder | File types | BIOS in `~/bios` |
+|---|---|---|---|---|
+| Game Boy | arqGBA | `~/roms/gb`{ style="white-space: nowrap" } | `gb` `zip` `7z` | Optional<br>`gb_bios.bin` |
+| Game Boy Color | arqGBA | `~/roms/gbc`{ style="white-space: nowrap" } | `gbc` `gb` `zip` `7z` | Optional<br>`gbc_bios.bin` |
+| Game Boy Advance | arqGBA | `~/roms/gba`{ style="white-space: nowrap" } | `gba` `zip` `7z` | Optional<br>`gba_bios.bin` |
+| Super Nintendo | arqSNES | `~/roms/snes`{ style="white-space: nowrap" } | `sfc` `smc` `zip` | None |
+| Nintendo 64 | arqN64 | `~/roms/n64`{ style="white-space: nowrap" } | `z64` `n64` `v64` `zip` `7z` | None[^n64] |
+| Mega Drive | arqGEN | `~/roms/md`{ style="white-space: nowrap" } | `md` `gen` `bin` `zip` | None |
+| Mega CD | arqGEN | `~/roms/segacd`{ style="white-space: nowrap" } | `chd` `cue` | **Required**<br>`bios_CD_U.bin`, `bios_CD_E.bin` or `bios_CD_J.bin` |
 
-[^n64]: armN64 writes its own `armN64/` cache folder into `~/bios`. Leave it there.
+[^n64]: arqN64 writes its own `arqN64/` cache folder into `~/bios`. Leave it there.
 
-For Mega CD, any one region is enough. The launcher refuses the game when none is present.
+**Game Boy family.** arqGBA has its own open-source BIOS and boot ROMs built in. Nintendo's are used only if you pick them in the emulator's BIOS option.
+
+**Mega CD.** Any one region is enough. The launcher refuses the game when none is present.
 
 ## Microsoft
 
@@ -64,19 +68,30 @@ For Mega CD, any one region is enough. The launcher refuses the game when none i
 | GameCube | Dolphin | `~/roms/gc`{ style="white-space: nowrap" } | `iso` `gcm` `gcz` `rvz` `ciso` `wia` | None |
 | Wii | Dolphin | `~/roms/wii`{ style="white-space: nowrap" } | `iso` `wbfs` `rvz` `gcz` `ciso` `wia` | None |
 | Wii U | Cemu | `~/roms/wiiu`{ style="white-space: nowrap" } | `wua` `wud` `wux` `rpx` | For `.wud` / `.wux` only<br>`keys.txt` |
+| Switch | Eden | `~/roms/switch`{ style="white-space: nowrap" } | `xci` `nsp` `nca` `nso` `nro` `nsz` `xcz` `nup` | **Required**<br>`switch/keys/prod.keys` |
 
 **Nintendo DS.** Games run on the built-in FreeBIOS without the BIOS files. You need real dumps only to boot the DS menu from Open.
 
 **Nintendo 3DS.** Only decrypted games work. A `.cia` has to be installed in Azahar first.
 
+**Switch.**
+
+- Put `prod.keys` (and `title.keys`, if you have it) in `~/bios/switch/keys/`. Without `prod.keys` the launcher stops the game before Eden starts.
+- Updates go in `~/roms/switch/update` and DLC in `~/roms/switch/dlc`. Eden picks them up from there, and they stay out of the library.
+- Firmware is optional. Install it once from Eden's own window (**Tools › Install Firmware**). It lands in `~/bios/switch/nand`.
+- Saves go to `~/saves/switch` like every other system. Eden has no save states.
+
 **Wii U.** `keys.txt` holds disc keys and is needed only for `.wud` and `.wux` dumps. A `.wua`, which holds the game, its update and DLC in one file, needs nothing.
 
 ## Sega
 
 | System | Emulator | ROM folder | File types | BIOS in `~/bios` |
 |---|---|---|---|---|
+| Saturn | Ymir | `~/roms/saturn`{ style="white-space: nowrap" } | `chd` `cue` `ccd` `mds` `iso` | **Required**<br>a Saturn BIOS (IPL) image |
 | Dreamcast | Flycast | `~/roms/dc`{ style="white-space: nowrap" } | `chd` `gdi` `cdi` `cue` | Optional<br>`dc_boot.bin` |
 
+**Saturn.** Any file name works: Ymir finds the BIOS in `~/bios` by its contents. Without one, Ymir opens its own welcome screen, which says what it is missing. Ymir has no RetroAchievements support.
+
 **Dreamcast.** Most games boot on Flycast's built-in BIOS. Naomi BIOS zips go in `~/bios` too.
 
 ## Sony
@@ -108,3 +123,7 @@ PortMaster installs each port as a launch script in `~/roms/ports`. Its own app
 ## Good to know
 
 **Copying files over the network.** `roms`, `bios`, `saves` and `states` are shared over Samba, so you can copy games and BIOS files from another computer. A soft factory reset keeps all four.
+
+**ROMs on an SD card.** Once RetroForge is [installed to internal storage](installation.md#installing-to-internal-storage), the free card slot is a second library. Put games in `roms/<system>/` at the root of the card, with the same folder names as `~/roms`. ext4, exFAT and FAT32 cards work, and **Settings › Disks › Format SD Card** prepares one for you. Its games appear a few seconds after the card goes in. A game on both shows twice, the card's copy marked "(SD card)". Ports do not run from a card.
+
+**RetroAchievements.** Sign in once and every emulator that supports it uses the same account, hardcore mode included.
diff --git a/docs/guide/faq.md b/docs/guide/faq.md
index 4cb4fa6..d63f3b1 100644
--- a/docs/guide/faq.md
+++ b/docs/guide/faq.md
@@ -20,3 +20,19 @@ description: Frequently asked questions about RetroForge.
 ??? question "Does it run Android apps?"
 
     No. RetroForge is a focused retro emulation system. It has no Android container.
+
+??? question "Can it play PC games?"
+
+    Yes. Valve's arm64 Steam client runs on the device, with Proton for Windows games, and GOG and Epic libraries install through the same Proton. Not every game runs on Arm. See [PC games and streaming](pc-games.md).
+
+??? question "Does RetroForge collect any data?"
+
+    One small anonymous report per boot: the device, its chip, the RetroForge release and the update channel. It tells the project which devices are in use and how fast an update rolls out. First boot asks, and **Settings › Developer › Usage data** turns it off at any time. Nothing is sent before you have seen that question.
+
+??? question "Can I go back to the SD card after installing to internal storage?"
+
+    Yes. Once RetroForge is on internal storage, Linux mode boots it rather than the card. Use OpenABL's **force external** option to boot the card again.
+
+??? question "How do I reset RetroForge?"
+
+    **Settings › General › Internal storage** has a factory reset. A soft reset keeps your ROMs, BIOS files, saves and states.
diff --git a/docs/guide/hotkeys.md b/docs/guide/hotkeys.md
index 1a1f6e4..d99e46a 100644
--- a/docs/guide/hotkeys.md
+++ b/docs/guide/hotkeys.md
@@ -53,7 +53,7 @@ Where an emulator differs from the usual layout, the table says how.
 
 | Emulator | ++"Guide"+"L1"++ | ++"Guide"+"R1"++ | ++"Guide"+"R2"++ | ++"Guide"+"Start"++ |
 |---|---|---|---|---|
-| **RetroArch**<br><small>GB · GBC · GBA · SNES · MD · Mega CD · N64</small> | Load state<br><small>current slot</small> | Save state<br><small>current slot</small> | Fast-forward<br><small>while held</small> | Quit<br><small>press twice</small> |
+| **arqGBA · arqSNES · arqN64 · arqGEN**<br><small>GB · GBC · GBA · SNES · N64 · MD · Mega CD</small> | Load state<br><small>current slot</small> | Save state<br><small>current slot</small> | Fast-forward<br><small>while held</small> | Quit<br><small>press twice</small> |
 | **DSperate**<br><small>Nintendo DS</small> | Load state | Save state | Fast-forward<br><small>while held</small> | Quit<br><small>battery save written</small> |
 | **Azahar**<br><small>Nintendo 3DS</small> | Quick load | Quick save | Turbo<br><small>toggle</small> | Exit |
 | **DuckStation**<br><small>PlayStation</small> | Quick load<br><small>slot 1</small> | Quick save<br><small>slot 1</small> | Fast-forward<br><small>while held</small> | Power off<br><small>resume state and memory cards written</small> |
@@ -61,13 +61,22 @@ Where an emulator differs from the usual layout, the table says how.
 | **RPCS3**<br><small>PlayStation 3</small> | Reboot from newest savestate | Create savestate | Frame limit<br><small>off / on</small> | Stop game |
 | **PPSSPP**<br><small>PSP</small> | Load state<br><small>current slot</small> | Save state<br><small>current slot</small> | Fast-forward<br><small>while held</small> | Exit<br><small>no dialog</small> |
 | **Dolphin**<br><small>GameCube · Wii</small> | Load state<br><small>slot 1</small> | Save state<br><small>slot 1</small> | No speed limit<br><small>while held</small> | Stop |
+| **Ymir**<br><small>Saturn</small> | Load state<br><small>current slot</small> | Save state<br><small>current slot</small> | Fast-forward<br><small>on / off</small> | Quit<br><small>backup RAM written</small> |
 | **Flycast**<br><small>Dreamcast</small> | Load state<br><small>current slot</small> | Save state<br><small>current slot</small> | Fast-forward<br><small>on / off</small> | Quit<br><small>resume state and VMU written</small> |
 | **Cemu**<br><small>Wii U</small> | — | — | Fast-forward<br><small>toggle, on release</small> | Exit<br><small>on release</small> |
+| **Eden**<br><small>Switch</small> | —<br><small>no save states</small> | —<br><small>no save states</small> | Turbo<br><small>toggle</small> | Exit |
 | **hakuX**<br><small>Xbox</small> | Load quick state | Save quick state | —<br><small>no fast-forward</small> | Quit<br><small>hard disk synced</small> |
 | **PortMaster**<br><small>Ports</small> | — | — | — | — |
 
 PortMaster has no hotkey layer: each port uses the plain pad and its own controls.
 
+### Other extras
+
+| Emulator | Press | Does |
+|---|---|---|
+| arqGBA · arqSNES · arqN64 · arqGEN | ++"Guide"+"Select"++ | The emulator's own menu |
+| PlayStation Remote Play | ++"Guide"+"Y"++ | The console's PS button |
+
 ### Extras for the dual-screen emulators
 
 | Emulator | Press | Does |
@@ -81,13 +90,15 @@ PortMaster has no hotkey layer: each port uses the plain pad and its own control
 
 ## Good to know
 
-**The emulator's own menu.** In RetroArch, DuckStation, ARMSX2, PPSSPP and Flycast, ++"Select"+"Start"++ still opens the emulator's own menu, with no Guide involved. DSperate's pause menu is on ++"Guide"+"Select"++ instead.
+**The emulator's own menu.** In DuckStation, ARMSX2, PPSSPP and Flycast, ++"Select"+"Start"++ still opens the emulator's own menu, with no Guide involved. The Arqulation emulators open theirs on ++"Guide"+"Select"++, so a game's own Select + Start stays the game's. DSperate's pause menu is on ++"Guide"+"Select"++ too.
+
+**Eden has no save states.** Switch games save the way they do on the console, to `~/saves/switch`.
 
 **Cemu acts on release.** Cemu runs its hotkeys when you let go of the button, so fast-forward and exit happen as you release R2 or Start.
 
 ??? info "How it works"
 
-    InputPlumber's Guide layer sends keyboard keys, and each emulator's preset configuration maps those keys to the actions above: mostly F1 load, F2 save, F3 fast-forward and F4 quit, plus F5, F6, F9, F10, P and M for the extras. hakuX's keys are fixed in the emulator, so it gets F5, Shift+F5 and Ctrl+Q directly.
+    InputPlumber's Guide layer sends keyboard keys, and each emulator's preset configuration maps those keys to the actions above: mostly F1 load, F2 save, F3 fast-forward and F4 quit, plus F5, F6, F9, F10, P and M for the extras. Where an emulator's keys are its own, the Guide layer sends those instead: F7, F5, Tab, F4 and Esc for the Arqulation emulators, F3, F2, F5 and Ctrl+Q for Ymir, and F5, Shift+F5 and Ctrl+Q for hakuX.
 
     The handhelds have no physical keyboard and no game binds the F-keys, so they never collide with anything.
 
diff --git a/docs/guide/index.md b/docs/guide/index.md
index f6c8798..922236c 100644
--- a/docs/guide/index.md
+++ b/docs/guide/index.md
@@ -21,6 +21,10 @@ RetroForge turns a Snapdragon handheld from AYANEO, AYN, Retroid, KONKR, MANGMI
 
     Which emulator runs each system, and where games and BIOS files go.
 
+-   :lucide-monitor-play: __[PC games and streaming](pc-games.md)__
+
+    Steam, GOG, Epic, Xbox Cloud Gaming, Moonlight, Remote Play and Play Together.
+
 -   :lucide-keyboard: __[Hotkeys](hotkeys.md)__
 
     Hold Guide for save states, fast-forward and quitting.
diff --git a/docs/guide/installation.md b/docs/guide/installation.md
index 1919f10..c834a0f 100644
--- a/docs/guide/installation.md
+++ b/docs/guide/installation.md
@@ -32,11 +32,24 @@ Use any image writer that accepts `.img.gz` files, such as [balenaEtcher](https:
 ## 3. Boot it
 
 1. Power the device off and insert the SD card.
-2. Power it on. OpenABL finds RetroForge on the SD card and offers it alongside Android.
-3. Choose RetroForge. The first boot takes a little longer while the system sets itself up for your device.
+2. Power it on and put OpenABL in Linux mode. OpenABL finds RetroForge on the SD card.
+    - Set your handheld in OpenABL's **Device model** setting, once per device. It decides which device tree RetroForge boots with.
+3. The first boot takes a little longer while the system sets itself up for your device and grows the home partition to fill the card. First boot then walks you through a short setup.
+
+!!! tip "Another Linux on internal storage?"
+
+    If the device already has a Linux system installed internally (ROCKNIX, say), it keeps winning the boot until you tell OpenABL to boot from the card.
 
 To go back to Android, power off, remove the SD card, and power on. Android is untouched.
 
 ## Installing to internal storage
 
-You can install RetroForge from an SD card to internal storage, alongside Android, from **Settings › General › Internal storage**. This keeps Android bootable but **erases Android's user data** (apps, saves and photos), it is entirely optional and you choose how much space Android keeps before anything is written.
+You can install RetroForge from an SD card to internal storage, alongside Android, from **Settings › General › Internal storage**. It is entirely optional.
+
+- Android stays bootable, but **its user data is erased** (apps, saves and photos) and it starts factory-reset. You choose how much space Android keeps before anything is written.
+- Connect to Wi-Fi first: the installer downloads the latest release from your update channel. Your Wi-Fi networks come across with it.
+- The new install starts with an empty home. Games and saves on the card do not come across.
+- Nothing is written until you confirm with a random button sequence on screen. Select aborts.
+- When it is done, power off and remove the card. From then on the device boots RetroForge from internal storage, and the free card slot can hold [more ROMs](emulators.md#good-to-know).
+
+OpenABL's **force external** option boots the card again.
diff --git a/docs/guide/pc-games.md b/docs/guide/pc-games.md
new file mode 100644
index 0000000..e63af41
--- /dev/null
+++ b/docs/guide/pc-games.md
@@ -0,0 +1,55 @@
+---
+title: PC games and streaming
+description: Steam, GOG, Epic and Xbox Cloud Gaming, and streaming with Moonlight, Remote Play and Play Together.
+---
+
+# PC games and streaming
+
+RetroForge is built for emulation, but it plays more than ROMs. PC games and streaming apps sit in the same library, beside your systems.
+
+## PC games
+
+<div class="grid cards" markdown>
+
+-   :fontawesome-brands-steam:{ .lg .middle } __Steam__
+
+    ---
+
+    Valve's own arm64 Steam client runs on the device. Windows games run through Proton (arm64 builds of Proton-CachyOS) and x86 Linux games through Steam's FEX tool.
+
+-   :lucide-store:{ .lg .middle } __GOG and Epic__
+
+    ---
+
+    Your GOG and Epic libraries appear as their own tabs, installed or not. Games install and launch through the same Proton, and cloud saves sync before a game starts and after it exits.
+
+-   :fontawesome-brands-xbox:{ .lg .middle } __Xbox Cloud Gaming__
+
+    ---
+
+    Game Pass's cloud catalogue streams in a browser, one tile per game. Nothing is installed.
+
+</div>
+
+**Signing in to GOG and Epic happens on your phone.** The device shows a QR code that opens the store's own sign-in page, so RetroForge never sees your password.
+
+!!! note "Not every PC game runs"
+
+    These are x86 games running on an Arm handheld. Many run well, some need a per-game fix, and games with anti-cheat that only supports x86 generally do not start.
+
+## Streaming
+
+The library's **Apps** tab holds the streaming apps and tools, so they stay out of All Games.
+
+| App | Does |
+|---|---|
+| **Moonlight** | Streams games from a PC running Sunshine. |
+| **PlayStation Remote Play** | Streams from your PS4 or PS5 with chiaki-ng. ++"Guide"+"Y"++ is the console's PS button. |
+| **TV Commander** | A two-pane file manager, for moving games and files around on the device. |
+
+### Play Together
+
+Most retro multiplayer is local multiplayer. **Play Together** lets a friend join your game as player 2 from somewhere else:
+
+- **Host** your session with Sunshine. Whatever is on your screen, any emulator or game, streams to your friend.
+- **Join** a friend's session with Moonlight, from another RetroForge device, a phone or a PC.
diff --git a/docs/guide/requirements.md b/docs/guide/requirements.md
index 0418cef..54a756e 100644
--- a/docs/guide/requirements.md
+++ b/docs/guide/requirements.md
@@ -25,4 +25,4 @@ RetroForge does not ship a bootloader. On a stock Android bootloader, a RetroFor
 
 ## An SD card
 
-A spare SD card to hold RetroForge. Everything on it is erased when the image is written, so back up anything you want to keep.
+A spare SD card of **16 GB or more** to hold RetroForge, or **64 GB or more** for a real ROM collection. Everything on it is erased when the image is written, so back up anything you want to keep. On first boot the home partition grows to fill the card.
diff --git a/docs/guide/updates.md b/docs/guide/updates.md
index 7f77e05..2c00ce8 100644
--- a/docs/guide/updates.md
+++ b/docs/guide/updates.md
@@ -14,7 +14,7 @@ RetroForge keeps two copies of the system, called slot A and slot B. You run fro
 1. The update is downloaded and its signature is checked. Anything not signed by RetroForge is refused.
 2. It is installed to the slot you are **not** running from, so a failed download or a power cut cannot damage the system you are using.
 3. On the next boot the device tries the new slot.
-4. If the new slot does not boot properly, the device rolls back to the previous one automatically.
+4. If the new slot does not boot properly within three tries, the device rolls back to the previous one automatically.
 
 The system itself is read-only, so an update always replaces it with exactly what was tested. Your settings and games live separately and carry over.
 
@@ -26,4 +26,6 @@ The system itself is read-only, so an update always replaces it with exactly wha
 | Beta | Trying upcoming changes before they reach stable. |
 | Nightly | Testers. Built every night from the latest code, and may break. |
 
+Switch channels in Settings. Switching checks the new channel at once, and going back to Stable offers Stable's release even if it is older than the one you run.
+
 Updates are not checked until you have finished first-boot setup.
diff --git a/docs/index.md b/docs/index.md
index 7ab4368..a5e5d74 100644
--- a/docs/index.md
+++ b/docs/index.md
@@ -46,7 +46,7 @@ hide:
 
     ---
 
-    RetroForge runs from an SD card and does not touch your Android install. Take the card out and the device is exactly as it was.
+    RetroForge runs from an SD card and does not touch your Android install. Take the card out and the device is exactly as it was. Install to internal storage later if you want to.
 
 -   :lucide-zap:{ .lg .middle } __Tuned for the hardware__
 
@@ -54,6 +54,24 @@ hide:
 
     A unified mainline-based kernel, our own Mesa/Turnip build and per-board profiles for controls, display, audio and power.
 
+-   :lucide-download-cloud:{ .lg .middle } __Emulators on demand__
+
+    ---
+
+    Twenty systems, from Game Boy to Switch. Each emulator is downloaded when you want it and updated on its own, so the system image stays small.
+
+-   :lucide-battery-charging:{ .lg .middle } __A real handheld__
+
+    ---
+
+    Suspend and wake (on the lid where there is one), brightness, fan curve, charge LEDs, gamepad and panel calibration, themes, Wi-Fi, Bluetooth and Tailscale.
+
+-   :lucide-monitor-play:{ .lg .middle } __PC games and streaming__
+
+    ---
+
+    Steam, GOG and Epic games through Proton, Xbox Cloud Gaming, Moonlight, PlayStation Remote Play, and Play Together for local multiplayer over the network.
+
 -   :lucide-git-branch:{ .lg .middle } __Open source__
 
     ---
diff --git a/zensical.toml b/zensical.toml
index fa2206d..b14709f 100644
--- a/zensical.toml
+++ b/zensical.toml
@@ -17,6 +17,7 @@ nav = [
     "guide/requirements.md",
     "guide/installation.md",
     "guide/emulators.md",
+    "guide/pc-games.md",
     "guide/hotkeys.md",
     "guide/updates.md",
     "guide/faq.md",
-- 
2.43.0
 
 
