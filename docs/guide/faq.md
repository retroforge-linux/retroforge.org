---
title: FAQ
description: Frequently asked questions about RetroForge.
---

# FAQ

??? question "Will RetroForge erase Android?"

    No. RetroForge runs from an SD card and does not touch Android. Remove the card and the device boots Android as before. The optional internal storage install is the only thing that changes Android, and it asks first.

??? question "Do I need OpenABL?"

    Yes. The stock bootloader on these handhelds will not start RetroForge. See [What you need](requirements.md).

??? question "Is there a different image for each device?"

    No. One image serves every [supported device](../devices/index.md). It recognises the board it is running on and configures itself.

??? question "Can I move my SD card to another device?"

    Yes. The image is the same for every device. On the new device RetroForge recognises the board and restarts once to pick up its settings, then carries on with your games and saves.

??? question "Does it run Android apps?"

    No. RetroForge is a focused retro emulation system. It has no Android container.

??? question "Can it play PC games?"

    Yes. Steam, GOG and Epic libraries install and launch on the device, with Proton for Windows games. Steam games start without the Steam client running. Not every game runs on Arm. See [PC games and streaming](pc-games.md).

??? question "Does RetroForge collect any data?"

    Only if you agree. A small anonymous report per boot containing the device, its chip, the RetroForge release and the update channel. It tells the project which devices are in use and how fast an update rolls out. First boot asks, and **Settings › Developer › Usage data** turns it off at any time. Nothing is sent before you have seen that question. All data can be viewed at [RetroForge Insights](https://insights.retroforge.org).

??? question "How do I get back to Android?"

    The power menu has an **Android** option, which restarts the device into Android once. **Bootloader** restarts into OpenABL's menu. From an SD card install you can also power off and remove the card.

??? question "Can I go back to the SD card after installing to internal storage?"

    Yes. Once RetroForge is on internal storage, Linux mode boots it rather than the card. Use OpenABL's **force external** option to boot the card again.

??? question "How do I reset RetroForge?"

    **Settings › General › Internal storage** has a factory reset. A soft reset keeps your ROMs, BIOS files, saves and states.
