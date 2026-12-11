# 💽 Commands: Disks, space and mounts

| Command | Purpose |
|---|---|
| `df -hT` | Space usage by mounted filesystem and type |
| `du -sh PATH` | Summarizes directory size |
| `du -h --max-depth=1 PATH` | Immediate subdirectory sizes |
| `lsblk -f` | Block devices, partitions and filesystem details |
| `findmnt` | Mounted filesystem tree |
| `blkid` | Filesystem UUID/type (may need sudo) |
| `mount` | Displays or attaches filesystems |
| `umount` | Detaches a mounted filesystem |

**`df` vs `du`:** `df` reports space on mounted filesystems; `du` estimates space consumed by files/directories.

```bash
df -hT
du -sh "$HOME"
sudo du -h --max-depth=1 /var 2>/dev/null
lsblk -f
findmnt
```

Mounting/unmounting changes system state. Verify the target and do not unmount a filesystem in use.
