# `/media` — Removable drives

Desktop Linux systems commonly mount USB drives, memory cards and other removable media under `/media/<username>/`.

```bash
ls -lah /media
lsblk -f
findmnt
```

Unmount removable storage before disconnecting it when possible.
