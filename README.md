<h3 align="center">
  <img src="https://raw.githubusercontent.com/nagi-hq/nagi/main/assets/logo.png" width="120" alt="Nagi logo"/><br/>
  凪 Nagi ISO
</h3>

<p align="center"><i>Dead calm.</i> The Nagi desktop on a USB stick, with an installer.</p>

> [!WARNING]
> There is no release yet. The installer erases the whole disk you choose.

It is Arch Linux with the CachyOS repos and kernel, and it starts the [Nagi desktop](https://github.com/nagi-hq/nagi) without changing anything on your disks. **Install nagi** then puts it on a disk, online (newest packages and the right graphics drivers) or offline (only what is on the stick).

Installing needs UEFI, a 64-bit PC, a disk of at least 25 GiB and Secure Boot turned off.

## Layout

| Path | What it is |
|---|---|
| `nagi/` | The desktop, pinned to one version of [nagi](https://github.com/nagi-hq/nagi) (a git submodule) |
| `iso/` | The live system, `iso/build` and the VM tests in `iso/test` |
| `installer/` | `menu.sh` asks the questions, `engine.sh` does the work |
| `dev/make-fix` | Makes a signed fix for an ISO that is already out |

## Build it yourself

You need Linux, [Docker](https://docs.docker.com/engine/install/), about 20 GB of free space and an internet connection. Everything is built inside an Arch container, so your own system doesn't have to be Arch and nothing is installed on it.

```sh
git clone --recurse-submodules https://github.com/nagi-hq/nagi-iso
cd nagi-iso
sudo docker run --rm --privileged -e ZSTD_LEVEL=3 -v "$PWD:/nagi" archlinux:latest /nagi/iso/build
```

The ISO lands in `iso/out/`. `ZSTD_LEVEL=3` builds faster and gives a bigger file; leave it out for the smallest one, as releases use. `--privileged` is needed because the build mounts file systems.

To test it in a VM, you need a CPU with virtualization turned on (`/dev/kvm`):

```sh
mode=uefi   # or bios, install, online
sudo docker run --rm --device /dev/kvm -v "$PWD:/nagi" -w /nagi archlinux:latest bash -c "
  pacman -Syu --noconfirm qemu-base qemu-hw-display-virtio-vga qemu-hw-display-virtio-gpu edk2-ovmf &&
  iso/test iso/out/*.iso $mode iso/out/$mode"
```

`uefi` and `bios` start the live desktop; `install` and `online` install it to a virtual disk and start that. Screenshots and logs land in `iso/out/<mode>/`.

An ISO you build looks for signed fixes from this repo. For your own version, change `FIXES_URL` in `installer/fixes.sh` and put your key in `installer/fix-signers`.

## Building on GitHub

GitHub Actions runs the same build and all four tests. It only starts by hand:

```sh
gh workflow run iso.yml                    # test ISO
gh workflow run iso.yml -f release=true    # release ISO: smaller, slower to build
```

To put a newer desktop on the ISO:

```
git submodule update --remote nagi && git commit -m "Update nagi" nagi
```

[MIT](LICENSE)
