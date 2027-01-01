---
title: FAQ
description: Frequently asked questions about RetroForge.
---

# FAQ

??? question "Will RetroForge erase Android?"

    No. RetroForge runs from an SD card and does not touch Android. Remove the card and the device boots Android as before. The optional internal storage install is the only thing that changes Android, and it asks first.

??? question "Do I need OpenABL?"

    Yes, on most devices, on a stock handheld: its Android bootloader will not start RetroForge. A device already running another UEFI compatible bootloader, such as Retroid or AYN devices, boots RetroForge without OpenABL. See [What you need](requirements.md).

??? question "Is there a different image for each device?"

    No. One image serves every [supported device](../devices/index.md). It recognises the board it is running on and configures itself.

??? question "What does the power button do?"

    A tap suspends the device and another wakes it. Hold it for a second to open the power menu, as on Android, and for ten seconds to power off.

??? question "Can I play my own music in the menus?"

    Yes. Put MP3, Ogg Vorbis or WAV files in `~/roms/bgm` (subfolders work, and so does `roms/bgm` on an SD card), then choose **Play in menus** or **Play in games and menus** under **Settings › Audio › Background music**. A random track plays, a little under the system volume. It is off by default.

??? question "Can I turn off the menu sounds or the boot animation?"

    Yes. The **Menu sounds** switch is in **Settings › Audio**, and the **Boot Animation** switch is in **Settings › General**.

??? question "How do I join a hotel or guest Wi-Fi with a login page?"

    Join the network as usual and its login page opens by itself, then closes once the internet works. If you need it again, **Settings › Network** has a **Sign in** button.

??? question "How healthy is my device's internal storage?"

    On devices with UFS storage, **Settings › Disks › UFS Health Check** shows how worn the storage is, any end-of-life warning, and when it was made.

??? question "Can I change the refresh rate?"

    Yes, from the quick bar or **Settings › Display**, which list the rates each screen supports. On dual-screen devices each screen has its own refresh rate and its own brightness slider.

??? question "Can I move my SD card to another device?"

    Yes. The image is the same for every device. On the new device RetroForge recognises the board and restarts once to pick up its settings, then carries on with your games and saves.

??? question "Does it run Android apps?"

    No. RetroForge is a focused retro emulation system. It has no Android container.

??? question "Can it play PC games?"

    Yes. Steam, GOG and Epic libraries install and launch on the device, with Proton for Windows games. Steam games start without the Steam client running. Not every game runs on Arm. See [PC games and streaming](pc-games.md).

??? question "Does RetroForge collect any data?"

    Only if you agree. A small anonymous report per boot containing the device, its chip, the RetroForge release and the update channel. It tells the project which devices are in use and how fast an update rolls out. First boot asks, and **Settings › Developer › Usage data** turns it off at any time. Nothing is sent before you have seen that question. All data can be viewed at [RetroForge Insights](https://insights.retroforge.org).

??? question "How do I get back to Android?"

    Choose **Bootloader** in the power menu to restart into OpenABL's menu, and pick Android there. From an SD card install you can also power off and remove the card.

??? question "Can I go back to the SD card after installing to internal storage?"

    Yes. Once RetroForge is on internal storage, Linux mode boots it rather than the card. Use OpenABL's **force external** option to boot the card again.

??? question "How do I reset RetroForge?"

    **Settings › General › Internal storage** has a factory reset. A soft reset keeps your ROMs, BIOS files, saves and states.
