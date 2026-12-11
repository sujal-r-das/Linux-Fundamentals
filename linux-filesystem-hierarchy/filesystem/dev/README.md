# `/dev` — Devices represented as files

Special entries let programs interact with devices and kernel facilities. They are not ordinary documents.

| Path | Purpose |
|---|---|
| `/dev/null` | Discards anything written to it |
| `/dev/zero` | Produces zero bytes when read |
| `/dev/random`, `/dev/urandom` | Kernel random-number interfaces |
| `/dev/tty` | Controlling terminal, when available |
| `/dev/pts/` | Pseudo-terminals for terminal sessions |
| `/dev/sda`, `/dev/nvme0n1` | Example disk device names; names vary |
| `/dev/loop0` | Example loop device |

```bash
ls -lah /dev
lsblk -f
ls -l /dev/disk/by-uuid
```
⚠️ Writing to the wrong disk device can destroy data.
