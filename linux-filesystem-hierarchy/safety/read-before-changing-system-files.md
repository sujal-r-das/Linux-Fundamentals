# ⚠️ Read Before Changing System Files

A command run with `sudo` can affect the whole machine.

## Safe habits
- Inspect before editing.
- Back up configuration before changing it.
- Use `sudo` only when required.
- Use `sudo visudo` for sudo policy edits.
- Use the package manager for package-managed software.
- Verify the exact disk/partition before storage operations.
- Unmount removable drives before disconnecting them.
- Never publish password hashes, private SSH keys, tokens or credentials.

## Treat these paths carefully
| Path | Why |
|---|---|
| `/etc/` | System/service configuration |
| `/boot/` | Kernel and bootloader files |
| `/usr/`, `/lib/` | Installed programs and libraries |
| `/var/lib/` | Persistent application/package state |
| `/dev/` | Device interfaces, including disks |
| `/sys/` | Some attributes change kernel/device behavior |
| `/root/` | Administrator's private files |

**Rule:** Observe → Understand → Back up → Change only what is needed → Verify.
