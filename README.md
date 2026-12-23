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

Clone it with `git clone --recurse-submodules https://github.com/nagi-hq/nagi-iso`.

## Building

GitHub Actions builds the ISO and tests it in VMs: boot with UEFI, boot with BIOS, install offline, install online. It only runs by hand:

```
gh workflow run iso.yml                    # test ISO
gh workflow run iso.yml -f release=true    # release ISO: smaller, slower to build
```

To put a newer desktop on the ISO:

```
git submodule update --remote nagi && git commit -m "Update nagi" nagi
```

[MIT](LICENSE)
