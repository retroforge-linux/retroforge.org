---
title: Installation
description: Write RetroForge to an SD card and boot it on your handheld.
---

# Installation

Before you start, make sure you have everything on [What you need](requirements.md), including OpenABL already installed.

## 1. Download the image

Download the latest `retroforge-<version>.img.gz` from the latest [GitHub](https://github.com/retroforge-linux/os-build/releases/latest) release page. There is one image for every supported device, so there is nothing to choose.

## 2. Write it to an SD card

Use any image writer that accepts `.img.gz` files, such as [balenaEtcher](https://etcher.balena.io/) or Raspberry Pi Imager's *Use custom* option.

=== "balenaEtcher"

    1. Open balenaEtcher and choose **Flash from file**.
    2. Select the `.img.gz` you downloaded.
    3. Select your SD card as the target and choose **Flash!**

=== "Linux command line"

    Find your SD card's device name with `lsblk`, then write the image to it. Double-check the device name: everything on it is overwritten.

    ```bash
    gunzip -c retroforge-<version>.img.gz | sudo dd of=/dev/sdX bs=4M conv=fsync status=progress
    ```

## 3. Boot it

1. Power the device off and insert the SD card.
2. Power it on and put OpenABL in Linux mode. OpenABL finds RetroForge on the SD card.
    - Set your handheld in OpenABL's **Device model** setting, once per device. It decides which device tree RetroForge boots with.
3. The first boot takes a little longer while the system sets itself up for your device and grows the home partition to fill the card. First boot then walks you through a short setup.

!!! tip "Another Linux on internal storage?"

    If the device already has a Linux system installed internally (ROCKNIX, say), it keeps winning the boot until you tell OpenABL to boot from the card.

To go back to Android, power off, remove the SD card, and power on, or choose **Bootloader** in the power menu and pick Android in OpenABL. Android is untouched.

## Installing to internal storage

You can install RetroForge from an SD card to internal storage, alongside Android, from **Settings › General › Internal storage**. It is entirely optional.

- Android stays bootable, but **its user data is erased** (apps, saves and photos) and it starts factory-reset. You choose how much space Android keeps before anything is written.
- Connect to Wi-Fi first: the installer downloads the latest release from your update channel. Your Wi-Fi networks come across with it.
- If your SD card's home fits in the space RetroForge gets, the installer offers to copy it across: ROMs, BIOS files, saves, states and settings. Otherwise, or if you choose **Start empty**, the new install starts with an empty home.
- Nothing is written until you confirm with a random button sequence on screen. Select aborts.
- When it is done, power off and remove the card. From then on the device boots RetroForge from internal storage, and the free card slot can hold [more ROMs](emulators.md#good-to-know).

OpenABL's **force external** option boots the card again.
