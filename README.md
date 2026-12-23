<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/sea-nagi.svg">
  <img src="assets/sea-asa.svg" width="100%" alt="凪 Nagi ISO. Ripples on the sea settle until the water is a mirror.">
</picture>

<br>

<p align="center">
  The <a href="https://github.com/nagi-hq/nagi">Nagi desktop</a>, running from a USB stick.<br>
  Look around first. Install it if you like it.
</p>

<p align="center">
  <a href="#how-it-goes">How it goes</a> &nbsp;·&nbsp;
  <a href="#what-you-need">What you need</a> &nbsp;·&nbsp;
  <a href="#what-you-get">What you get</a> &nbsp;·&nbsp;
  <a href="#build-it-yourself">Build it yourself</a>
</p>

<br>

> [!NOTE]
> There is no release to download yet. Until then, you can [build it yourself](#build-it-yourself).

## How it goes

1. **Start from the stick.** Pick *nagi live*. If the screen stays black, pick *nagi live (safe graphics)*.
2. **Look around.** Try your Wi-Fi, sound and screen. Nothing on your disks changes.
3. **Open *Install nagi*.** It asks for your language, keyboard, time zone, disk, name and password, then shows a summary. Nothing is written until you confirm.
4. **Restart** without the stick, and log in.

> [!WARNING]
> The installer erases the whole disk you choose. It can't install next to Windows or another Linux yet.

There are two ways to install:

| | Online | Offline |
|---|---|---|
| **Packages** | The newest ones | The ones on the stick |
| **Graphics drivers** | Found and installed for you | Install them later with one command |
| **Internet** | Needed | Not needed |

## What you need

| | |
|---|---|
| **Computer** | 64-bit PC with UEFI |
| **Secure Boot** | Turned off |
| **Disk** | 25 GiB or more, all of it for Nagi |
| **USB stick** | 8 GB or more. Writing the ISO erases it |

The live desktop also starts on older BIOS computers, but installing needs UEFI.

## What you get

- **The Nagi desktop**: COSMIC, zsh, and matching colors in the terminal and editor
- **Arch Linux underneath**, with the CachyOS repos and kernel
- **Snapshots** before and after every package change, which you can start from the boot menu
- **btrfs** with compression, and a 4 GiB boot partition with room for several kernels
- **Fixes for the installer itself**: if a problem is found after a release, the installer offers a signed fix when it opens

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
| `online` | The same with an online install |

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
