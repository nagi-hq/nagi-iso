<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/sea-nagi.svg">
  <img src="assets/sea-asa.svg" width="100%" alt="凪 Nagi ISO. Ripples on the sea settle until the water is a mirror.">
</picture>

<br>

<p align="center">
  <b>The Nagi desktop on a USB stick.</b><br>
  Start it, look around, and install it if you like it.
</p>

<p align="center">
  <a href="https://github.com/nagi-hq/nagi"><img alt="Desktop: COSMIC" src="https://img.shields.io/badge/desktop-COSMIC-a2c9fd?style=for-the-badge&labelColor=0a131d&color=a2c9fd"></a>
  <img alt="Base: Arch and CachyOS" src="https://img.shields.io/badge/base-Arch_%2B_CachyOS-bbc7db?style=for-the-badge&labelColor=0a131d&color=bbc7db">
  <a href="https://github.com/nagi-hq/nagi-iso/actions/workflows/iso.yml"><img alt="Checked by 4 VM tests" src="https://img.shields.io/badge/checked_by-4_VM_tests-9fd3b0?style=for-the-badge&labelColor=0a131d&color=9fd3b0"></a>
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-d6bee4?style=for-the-badge&labelColor=0a131d&color=d6bee4"></a>
</p>

<p align="center">
  <a href="#from-stick-to-desktop">Install</a> &nbsp;·&nbsp;
  <a href="#before-you-start">Requirements</a> &nbsp;·&nbsp;
  <a href="#what-you-get">What you get</a> &nbsp;·&nbsp;
  <a href="#build-it-yourself">Build it</a>
</p>

> [!NOTE]
> There is no release to download yet. Until then, you can [build it yourself](#build-it-yourself).

<br>

## From stick to desktop

1. **Start from the stick.** Pick *nagi live*. If the screen stays black, pick *nagi live (safe graphics)*.
2. **Look around.** Try your Wi-Fi, sound and screen. Nothing on your disks changes.
3. **Open *Install nagi*** and answer a few questions. The last one looks like this:

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/installer-nagi.svg">
  <img src="assets/installer-asa.svg" width="82%" alt="The installer's summary: the disk that will be erased, the choices you made, and the buttons Erase and install, and Cancel. Cancel is selected.">
</picture>
</p>

4. **Confirm, then restart** without the stick. Nothing is written before you confirm, and *Cancel* is what's selected.

> [!WARNING]
> The installer erases the whole disk you choose. It can't install next to Windows or another Linux yet.

### Online or offline?

**Online** installs the newest packages and finds the right graphics drivers for you. Choose this one if you have internet.

**Offline** installs exactly what is on the stick. Once you're connected, one command brings the updates and drivers:

```sh
sudo pacman -Syu && sudo chwd -a
```

<br>

## Before you start

- A **64-bit PC with UEFI**, and **Secure Boot turned off**
- A **disk of 25 GiB or more** that Nagi can have to itself
- A **USB stick of 8 GB or more**. Writing the ISO erases it

Older BIOS computers can start the live desktop, but not install it.

<br>

## What you get

- **A finished desktop.** COSMIC, zsh, and the same quiet colors in the terminal and editor
- **A way back.** A snapshot before and after every package change, ready to start from the boot menu
- **Encryption, if you want it.** A password at every start keeps others out of your files if the computer is lost. Only the boot partition stays readable
- **Arch Linux underneath.** With the CachyOS repos and kernel
- **A tidy disk.** Compressed btrfs, and a 4 GiB boot partition with room for several kernels
- **An installer that can be fixed.** If a release has a problem, the installer offers a signed fix when it opens

<br>

## Build it yourself

You need Linux, [Docker](https://docs.docker.com/engine/install/), about 20 GB of free space and an internet connection. Everything happens inside an Arch container, so nothing is installed on your system and it doesn't have to be Arch.

```sh
git clone --recurse-submodules https://github.com/nagi-hq/nagi-iso
cd nagi-iso
sudo docker run --rm --privileged -e ZSTD_LEVEL=3 -v "$PWD:/nagi" archlinux:latest /nagi/iso/build
```

The ISO lands in `iso/out/`. `ZSTD_LEVEL=3` builds faster but gives a bigger file. Leave it out for the smallest one, as releases use.

<details>
<summary><b>Test it in a VM</b></summary>
<br>

You need a CPU with virtualization turned on (`/dev/kvm`).

```sh
mode=uefi
sudo docker run --rm --device /dev/kvm -v "$PWD:/nagi" -w /nagi archlinux:latest bash -c "
  pacman -Syu --noconfirm qemu-base qemu-hw-display-virtio-vga qemu-hw-display-virtio-gpu edk2-ovmf &&
  iso/test iso/out/*.iso $mode iso/out/$mode"
```

| Mode | What it checks |
|---|---|
| `uefi` | The live desktop starts on a UEFI computer |
| `bios` | The live desktop starts on a BIOS computer |
| `install` | An offline install works, and the installed system starts |
| `online` | The same with an online install on an encrypted disk |

Screenshots and logs land in `iso/out/<mode>/`.

</details>

<details>
<summary><b>Build it on GitHub</b></summary>
<br>

GitHub Actions runs the same build and all four tests. It only starts by hand:

```sh
gh workflow run iso.yml                    # test ISO
gh workflow run iso.yml -f release=true    # release ISO: smaller, slower to build
```

</details>

<details>
<summary><b>Change what's on it</b></summary>
<br>

| Path | What it is |
|---|---|
| `nagi/` | The desktop, pinned to one version of [nagi](https://github.com/nagi-hq/nagi) (a git submodule) |
| `iso/` | The live system, its build script and the VM tests |
| `installer/` | `menu.sh` asks the questions, `engine.sh` does the work |
| `dev/make-fix` | Makes a signed fix for an ISO that is already out |

To move to the newest desktop:

```sh
git submodule update --remote nagi
git commit -m "Update nagi" nagi
```

An ISO you build looks for signed fixes from this repo. For your own version, change `FIXES_URL` in `installer/fixes.sh` and put your key in `installer/fix-signers`.

</details>

<br>

<p align="center">Something wrong? <a href="https://github.com/nagi-hq/nagi-iso/issues/new/choose">Report it</a>. A question? <a href="https://github.com/nagi-hq/nagi/discussions">Ask here</a>.</p>

<p align="center"><a href="LICENSE">MIT</a></p>
