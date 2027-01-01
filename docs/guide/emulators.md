---
title: Emulators, ROMs and BIOS
description: Which emulator runs each system, where its games go, and which BIOS files it needs.
---

# Emulators, ROMs and BIOS

Which emulator runs each system, where to put its games, and which BIOS or firmware files it needs.

Emulators are installed on demand from **Main menu › Apps**. Each one is downloaded, checked, and kept in your home, so it can be updated or rolled back on its own without a system update. When an installed emulator or app has a newer version, RetroForge tells you with a notification, never during a game, and the **Updates** page at the top of Apps lists what has a newer version, with **Check**, each app's **Update** and **Update all**. Deleting an emulator asks step by step whether to remove the emulator, its settings and its data, and **Left over** lists files from emulators you have deleted or that have left the catalogue, so you can clean them up.

<div class="grid cards" markdown>

-   :lucide-folder-open:{ .lg .middle } __`~/roms/<system>/`__

    ---

    **One folder per system.** Each game file becomes a card in the library. An `.m3u` playlist wins over the discs it lists, so a multi-disc game shows up once.

-   :lucide-hard-drive:{ .lg .middle } __`~/bios/`__

    ---

    **One flat folder for every BIOS.** No per-system subfolders: every file has its own name, so they never collide.

</div>

In the tables below, a BIOS is:

- **Required** if games do not start without it.
- **Optional** if games run on a built-in replacement without it.
- **None** if the emulator needs nothing.

## Microsoft

| System | Emulator | ROM folder | File types | BIOS in `~/bios` |
|---|---|---|---|---|
| Xbox | hakuX | `~/roms/xbox`{ style="white-space: nowrap" } | `chd` `iso` `xiso` | None (HLE) |

**Xbox.** hakuX needs no BIOS, MCPX ROM or hard-disk image. It takes XISO, full `.iso` (XGD1 to XGD3) and DVD `.chd` only.

## Nintendo

| System | Emulator | ROM folder | File types | BIOS in `~/bios` |
|---|---|---|---|---|
| Game Boy | arqGBA | `~/roms/gb`{ style="white-space: nowrap" } | `7z` `gb` `zip` | Optional<br>`gb_bios.bin` |
| Game Boy Color | arqGBA | `~/roms/gbc`{ style="white-space: nowrap" } | `7z` `gb` `gbc` `zip` | Optional<br>`gbc_bios.bin` |
| Game Boy Advance | arqGBA | `~/roms/gba`{ style="white-space: nowrap" } | `7z` `gba` `zip` | Optional<br>`gba_bios.bin` |
| GameCube | Dolphin | `~/roms/gamecube`{ style="white-space: nowrap" } | `ciso` `dol` `elf` `gcm` `gcz` `iso` `m3u` `rvz` `tgc` `wia` | None |
| NES | arqNES | `~/roms/nes`{ style="white-space: nowrap" } | `7z` `fds` `nes` `unf` `unif` `zip` | None |
| Nintendo DS | DSperate | `~/roms/nds`{ style="white-space: nowrap" } | `7z` `cia` `nds` `zip` | Optional<br>`bios9.bin` `bios7.bin` `firmware.bin` |
| Nintendo 3DS | Azahar | `~/roms/3ds`{ style="white-space: nowrap" } | `3ds` `3dsx` `app` `axf` `cci` `cxi` `elf` `z3dsx` `zcci` `zcxi` | None |
| Nintendo 64 | arqN64 | `~/roms/n64`{ style="white-space: nowrap" } | `7z` `n64` `ndd` `v64` `z64` `zip` | None[^n64] |
| Super Nintendo | arqSNES | `~/roms/snes`{ style="white-space: nowrap" } | `7z` `bs` `sfc` `smc` `st` `zip` | None |
| Switch | Eden | `~/roms/switch`{ style="white-space: nowrap" } | `nca` `nro` `nso` `nsp` `nsz` `nup` `xci` `xcz` | **Required**<br>`switch/keys/prod.keys` |
| Wii | Dolphin | `~/roms/wii`{ style="white-space: nowrap" } | `ciso` `dol` `elf` `gcz` `iso` `nfs` `rvz` `wad` `wbfs` `wia` | None |
| Wii U | Cemu | `~/roms/wiiu`{ style="white-space: nowrap" } | `elf` `iso` `rpx` `wua` `wud` `wuhb` `wux` | For `.wud` / `.wux` only<br>`keys.txt` |

**Game Boy family.** arqGBA has its own open-source BIOS and boot ROMs built in. Nintendo's are used only if you pick them in the emulator's BIOS option.

**Nintendo DS.** Games run on the built-in FreeBIOS without the BIOS files. You need real dumps only to boot the DS menu from Open.

**Nintendo 3DS.** Only decrypted games work. A `.cia` has to be installed in Azahar first.

**Switch.**

- Put `prod.keys` (and `title.keys`, if you have it) in `~/bios/switch/keys/`. Without `prod.keys` the launcher stops the game before Eden starts.
- Updates go in `~/roms/switch/update` and DLC in `~/roms/switch/dlc`. Eden picks them up from there, and they stay out of the library.
- Firmware is optional. Install it once from Eden's own window (**Tools › Install Firmware**). It lands in `~/bios/switch/nand`.
- Saves go to `~/saves/switch` like every other system. Eden has no save states.

**Wii U.** `keys.txt` holds disc keys and is needed only for `.wud` and `.wux` dumps. A `.wua`, which holds the game, its update and DLC in one file, needs nothing.

## Sega

| System | Emulator | ROM folder | File types | BIOS in `~/bios` |
|---|---|---|---|---|
| 32X | arqGEN | `~/roms/sega32x`{ style="white-space: nowrap" } | `32x` `7z` `bin` `md` `smd` `zip` | None |
| Dreamcast | Flycast | `~/roms/dreamcast`{ style="white-space: nowrap" } | `cdi` `chd` `cue` `gdi` | Optional<br>`dc_boot.bin` |
| Game Gear | arqGEN | `~/roms/gamegear`{ style="white-space: nowrap" } | `7z` `bin` `gg` `zip` | None |
| Genesis | arqGEN | `~/roms/genesis`{ style="white-space: nowrap" } | `7z` `bin` `gen` `md` `sg` `smd` `zip` | None |
| Master System | arqGEN | `~/roms/mastersystem`{ style="white-space: nowrap" } | `7z` `bin` `sms` `zip` | None |
| Mega CD | arqGEN | `~/roms/megacd`{ style="white-space: nowrap" } | `chd` `cue` `iso` `m3u` | **Required**<br>`bios_CD_U.bin`, `bios_CD_E.bin` or `bios_CD_J.bin` |
| Mega Drive | arqGEN | `~/roms/megadrive`{ style="white-space: nowrap" } | `7z` `bin` `gen` `md` `smd` `zip` | None |
| Saturn | Ymir | `~/roms/saturn`{ style="white-space: nowrap" } | `ccd` `chd` `cue` `iso` `mds` | **Required**<br>a Saturn BIOS (IPL) image |
| Sega CD | arqGEN | `~/roms/segacd`{ style="white-space: nowrap" } | `chd` `cue` `iso` `m3u` | **Required**<br>`bios_CD_U.bin`, `bios_CD_E.bin` or `bios_CD_J.bin` |

**Dreamcast.** Most games boot on Flycast's built-in BIOS. Naomi BIOS zips go in `~/bios` too.

**Mega Drive and Genesis, Mega CD and Sega CD.** These are the same consoles under their regional names. Each pair has two folders so you can keep your collections apart, and arqGEN plays both. arqGEN goes by the folder, so a `.bin` in `mastersystem`, `gamegear` or `sega32x` is never mistaken for a Mega Drive game.

**Mega CD and Sega CD.** Any one region's BIOS is enough. The launcher refuses the game when none is present.

**Saturn.** Any file name works: Ymir finds the BIOS in `~/bios` by its contents. Without one, Ymir opens its own welcome screen, which says what it is missing. Ymir has no RetroAchievements support.

## Sony

| System | Emulator | ROM folder | File types | BIOS in `~/bios` |
|---|---|---|---|---|
| PlayStation | DuckStation | `~/roms/psx`{ style="white-space: nowrap" } | `ccd` `chd` `cue` `ecm` `img` `iso` `m3u` `mds` `pbp` `psexe` | **Required**<br>a PS1 BIOS image, such as `scph5501.bin` |
| PlayStation 2 | ARMSX2 | `~/roms/ps2`{ style="white-space: nowrap" } | `chd` `cso` `cue` `elf` `gz` `img` `iso` `mdf` `zso` | **Required**<br>a PS2 BIOS image |
| PSP | PPSSPP | `~/roms/psp`{ style="white-space: nowrap" } | `chd` `cso` `elf` `iso` `pbp` | None (HLE) |
| PlayStation 3 | RPCS3 | `~/roms/ps3`{ style="white-space: nowrap" } | `iso` `psn`, and disc folders | **Required**<br>`PS3UPDAT.PUP` |

**PlayStation and PlayStation 2.** Any file name works. DuckStation and ARMSX2 search `~/bios` and pick a matching image themselves.

**PlayStation 3.**

- The firmware, `PS3UPDAT.PUP`, is installed once on the first launch. Without it no game starts.
- A disc folder is any folder containing `PS3_GAME/USRDIR/EBOOT.BIN`.
- A redump `.iso` also needs its `.dkey` file beside it.
- PSN `.pkg` files go in `~/roms/ps3/psn`, to be installed from **Settings › Library**.

## Ports

| System | Emulator | ROM folder | File types | BIOS in `~/bios` |
|---|---|---|---|---|
| Ports | PortMaster | `~/roms/ports`{ style="white-space: nowrap" } | `sh` | None |

PortMaster installs each port as a launch script in `~/roms/ports`. Its own app lives in `~/roms/ports/PortMaster`.

## RetroArch

RetroArch is available as an app from **Main menu › Apps**, for anything the emulators above do not cover. Once installed it also has a card in **Library › Apps**. It comes with no cores: download the cores you want in RetroArch itself (**Online Updater › Core Downloader**).

You can then run games from the library with a core you downloaded, instead of the system's own emulator:

- **One game:** **Game settings › Emulator › Run with**.
- **A whole system:** the Systems list on RetroArch's page in **Main menu › Apps**.

A core shows up for every system its RetroArch info file lists. If a game's own emulator is not installed, the game offers to install it. Its file browser starts in `~/roms` and it reads BIOS files from `~/bios`, but it keeps its saves and states in its own `~/.config/retroarch` folder, so it never overwrites a save from the emulator a system normally uses.

## Good to know

**Disc games in their own folder.** For disc-based systems (PlayStation, PlayStation 2, Saturn, Mega CD, Sega CD, Dreamcast, GameCube, Wii and Xbox) a game can sit in a subfolder of its own, such as `~/roms/dreamcast/Crazy Taxi (USA)/Crazy Taxi (USA).cue` with its tracks, and still shows as one card. One level of subfolders is read.

**Copying files over USB.** Plug the device into a computer and it shows up as a drive holding your home folder, through MTP: Windows Explorer opens it directly, Linux file managers too, and on a Mac use an MTP app such as OpenMTP. When an SD card is in use for ROMs, it shows as a second storage called `sdcard`.

**Copying files over the network.** `roms`, `bios`, `saves` and `states` are shared over Samba, so you can copy games and BIOS files from another computer. A soft factory reset keeps all four.

**ROMs on an SD card.** Once RetroForge is [installed to internal storage](installation.md#installing-to-internal-storage), the free card slot is a second library. Put games in `roms/<system>/` at the root of the card, with the same folder names as `~/roms`. ext4, exFAT and FAT32 cards work, and **Settings › Disks › Format SD Card** prepares one for you. Its games appear a few seconds after the card goes in. A game on both shows twice, the card's copy marked "(SD card)". Ports do not run from a card.

**RetroAchievements.** Sign in once and every emulator that supports it uses the same account, hardcore mode included.
