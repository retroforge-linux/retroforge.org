---
title: Building
description: Build a RetroForge image yourself.
---

# Building

Everything goes through the top-level `Makefile`, which wires the per-stage scripts into one incremental graph. The kernel, rootfs assembly, boot packaging and bundling all cross-compile inside the `retroforge-build` Docker image.

!!! warning

    Never invoke the stage scripts by hand. Always go through `make`.

## Common targets

```sh
make help      # every target and knob
make sdcard       # full image -> out/images/sdcard.img.gz
make kernel       # vmlinuz (Image.gz) + dtbs + modules
make overlay      # the from-source packages in packages/ -> a local pacman repo
make bundle       # a RAUC update bundle (PKIDIR= to sign for real)
make test         # offline suites: no build, no container, no root, no device
make verify-lock  # the lock's retroforge rows against packages/ (seconds, offline)
```

## Developer builds

Dev versus release is selected by the **environment**, not by a make variable, and it must be sourced before every invocation:

```sh
set -a; . ./dev.env; set +a
```

`RETROFORGE_DEV=1` bakes in Wi-Fi credentials, an SSH key and the developer package set.

!!! tip

    A bare `make` after a dev build flips the mode and rebuilds the other one. Source `dev.env` in every shell you build from.

## Pinned sources

Every download the build makes is pinned by hash and read first from [retroforge-linux/source-mirror](https://github.com/retroforge-linux/source-mirror), so one upstream host going down does not stop a build.

Changing anything under `packages/<pkg>/` moves that package's row in `rootfs/manifest.lock`. Run this before every commit:

```sh
bash packages/verify-lock-rows.sh
```

## Releases

Releases are cut by CI:

| Tag | Publishes |
|---|---|
| `image/vX.Y.Z` | A new SD card image on GitHub Releases |
| `ota/vX.Y.Z` | An update on the Stable channel |
| `ota/vX.Y.Z-beta.N` | An update on the Beta channel |

`main` is published to the Nightly channel every night.
