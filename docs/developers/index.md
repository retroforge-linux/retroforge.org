---
title: Developers
description: How RetroForge is put together.
---

# Developers

RetroForge is an immutable, A/B-updatable aarch64 Linux distribution for Qualcomm mobile silicon: **SDM845, SM4450, SM6115, SM7750, SM8250, SM8550, SM8650 and SM8750**. It is built on Valve's Steam Frame ("deckard") aarch64 Arch Linux port, pinned to a snapshot.

- The root is **read-only**, bootstrapped from a locked package closure into a sealed, zstd-compressed Btrfs image. `/etc` is an overlay on the per-slot `/var`, and `/home` is shared.
- Updates are signed **RAUC bundles** installed to the inactive slot and published to `ota.retroforge.org`.
- The build is **unified**: one image for every supported SoC, and one mainline-based kernel carrying the union of drivers and device trees.
- Steam games run through Proton and Steam's FEX tool in Steam Linux Runtime 4 arm64, installed and launched by `steamcli` without the Steam client. There is no Android container.

## Boot flow

There is no second-stage bootloader. OpenABL reads Boot Loader Specification entries directly: one entry per slot, on that slot's own boot partition. The ESP's `loader.conf` names the primary slot, each entry counts three tries before OpenABL falls back to the other slot, and OpenABL loads the DTB of its **Device model** setting.

Devices whose bootloader is not OpenABL (stock) start RetroForge's own loader, [blsboot](https://github.com/retroforge-linux/blsboot), from `\EFI\BOOT\BOOTAA64.EFI` on the ESP. It reads the same entries, counts the same tries and picks the board's DTB by its model, asking when it cannot tell. Under OpenABL 1.4, which starts that file first, the loader follows OpenABL's Device model and asks nothing.

```mermaid
flowchart LR
  XBL[XBL] --> ABL[OpenABL]
  ABL --> E[BLS entry<br/>slot A or B, three tries]
  E --> K[Unified kernel<br/>+ Device model DTB]
  K --> R[Read-only root]
```

## Partitions

The card carries eight partitions, mirroring SteamOS's layout:

| # | Partition | Size | Holds |
|---|---|---|---|
| 1 | `esp` | 128M | `loader.conf`: the primary slot |
| 2-3 | `boot-a`, `boot-b` | 128M each | Each slot's boot entries, kernel, initramfs and DTBs |
| 4-5 | `rootfs-a`, `rootfs-b` | 2G each | The read-only Btrfs root |
| 6-7 | `var-a`, `var-b` | 256M each | Per-slot `/var`, and `/etc`'s overlay |
| 8 | `home` | the rest | The player's home: ROMs, BIOS, saves, emulators, Steam |

## Source layout

The build lives in the `os-build` repository. Its tree follows the order a build happens in: assemble a root, lay it onto a disk, ship it to a device.

| Path | Purpose |
|---|---|
| `rootfs/` | What is inside a root: the package closure, the bootstrap, and the seal, trim and guard steps |
| `rootfs/overlay/` | Files injected into every root, mirroring the device's filesystem: services, device profiles, the emulator catalogue, the Steam and store glue |
| `rootfs/conf/` | The declarative inputs: `pacman.conf`, `os-release`, `trim.list`, `seal.list` |
| `image/` | Turning a root into partitions: the A/B layout, initramfs and SD card assembler |
| `boot/` | UEFI boot: the board table and the common kernel command line every Boot Loader Specification entry is written from |
| `ota/` | Signed RAUC bundles, the update channels and their publishing |
| `installer/` | The internal-storage installer |
| `packages/` | PKGBUILDs, source pins and patches for what RetroForge patches or version-bumps (OpenGamepadUI, gamescope, Mesa, InputPlumber, Sunshine, ...) |
| `kernel/` | The unified kernel: source pin, config fragments, patches and device trees |
| `firmware/` | Fetch-and-verify recipes for open and vendor firmware |
| `apps/` | RetroForge's own programs: the OpenGamepadUI plugin, the boot splash and PortMaster's gamepad interposer |
| `insights-server/` | The server and stats page behind the anonymous usage report. Not part of the image |
| `mirror/`, `tools/` | The source-mirror lock, and developer tools |
| `tests/` | The offline test suites |
| `build/` | Where the build itself is pinned: the cross-compile `Dockerfile`, the builder digest and the repo snapshot |

<div class="grid cards" markdown>

-   :lucide-hammer: __[Building](building.md)__

    Build an image or a kernel yourself.

-   :lucide-circuit-board: __[Adding a board](adding-a-board.md)__

    Bring up a new handheld.

</div>
