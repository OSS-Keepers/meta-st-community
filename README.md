# meta-st-community

A Yocto Project BSP layer for STMicroelectronics boards (STM32MP15* for now) , built
entirely from upstream components: OE-core, meta-arm, mainline TF-A,
OP-TEE, U-Boot and Linux. It does not use ST's vendor layers (meta-st-stm32mp).

Supported release: **Yocto Project 6.0 "Wrynose"**.

## Supported boards

| Machine | Board |
|---|---|
| `stm32mp157f-dk2` | STM32MP157F-DK2 Discovery kit |

## Boot chain

| Stage | Component | Source |
|---|---|---|
| First-stage bootloader | TF-A BL2 (`tf-a-stm32mp157f-dk2.stm32`) | meta-arm `trusted-firmware-a` (2.14 LTS) |
| Secure monitor, SCMI server | OP-TEE OS, flavor `stm32mp1-157C_DK2_SCMI` | meta-arm `optee-os` |
| Bootloader | U-Boot, `stm32mp15_defconfig`, DT `st/stm32mp157f-dk2` | OE-core `u-boot` |
| Kernel | `linux-yocto` 6.18, kernel type `base`, booted as a FIT image | OE-core `linux-yocto`, `linux-yocto-fitimage` |

## Requirements

- A Linux host with Docker (or Podman, with `KAS_CONTAINER_ENGINE=podman`).
  If you don't specify your own container, the default kas container is going to be used.
- Around 50 GB of free disk space.
- A microSD card of at least 2 GB.

## Building

Clone the layer and start a shell in the kas build container:

```
git clone https://github.com/OSS-Keepers/meta-st-community.git
cd meta-st-community
./kas-docker shell kas/base.yml:kas/demo.yml
```

- `kas-docker` is kas's `kas-container` script (version 5.5). It checks out
  the repositories pinned in `kas/base.yml` and `kas/demo.yml` into
  `external/`, generates the build configuration in `build/`, and opens a
  shell with the BitBake environment set up.
- `kas/base.yml` pins BitBake, OE-core, meta-openembedded and meta-arm.
  `kas/demo.yml` adds the Poky distribution and sets the target to
  `core-image-minimal`.

The kas files don't set a machine, so select the board when building.
Inside the shell, run:

```
MACHINE=stm32mp157f-dk2 bitbake core-image-minimal
```

The results are in `build/tmp/deploy/images/stm32mp157f-dk2/`, including:

- `core-image-minimal-stm32mp157f-dk2.rootfs.wic.zst`: the SD card image
- `core-image-minimal-stm32mp157f-dk2.rootfs.wic.bmap`: its block map
- `tf-a-stm32mp157f-dk2.stm32` and `fip-stm32mp157f-dk2.bin`: the boot firmware
- `fitImage`: the kernel and device tree

## Flashing the SD card

With `bmaptool`:

```
bmaptool copy build/tmp/deploy/images/stm32mp157f-dk2/core-image-minimal-stm32mp157f-dk2.rootfs.wic.zst /dev/sdX
```

Replace `/dev/sdX` with your card reader's device.

## Booting the STM32MP157F-DK2

1. Set the boot switch **SW1** to SD card boot: **BOOT0 = ON, BOOT2 = ON**.
   With both switches OFF, the board waits for STM32CubeProgrammer over
   USB/UART instead. (See "Switch Setting for Boot Mode" in U-Boot's
   `doc/board/st/stm32mp1.rst`.)
2. Insert the SD card.
3. Connect the ST-LINK micro-USB port (CN11) to your PC and open its serial
   port at **115200 8N1**. The console is `ttySTM0`.
4. Power the board from a **5 V / 3 A USB-C** supply. With a weaker supply,
   U-Boot prints a warning and the board can become unstable under load.

## License

MIT, see [LICENSE](LICENSE). Upstream components keep their own licenses.
