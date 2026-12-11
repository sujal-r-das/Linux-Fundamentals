# `/boot` — The Linux startup toolkit

Contains files used to start Linux. Names vary by kernel, distribution and bootloader.

| Example | Purpose |
|---|---|
| `vmlinuz-*` | Linux kernel image |
| `initrd.img-*` / `initramfs-*` | Initial RAM filesystem used early in boot |
| `grub/` | GRUB files/configuration when GRUB is used |
| `config-*` | Kernel build configuration |
| `System.map-*` | Kernel symbol map on many systems |
| `efi/` | EFI boot files on some UEFI layouts |

```bash
ls -lah /boot
uname -r                 # Running kernel release
find /boot -maxdepth 2 -type f
```
⚠️ Never manually delete kernel or bootloader files.
