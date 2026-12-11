# `/run` — Runtime state since boot

Stores volatile runtime data created after boot. It is commonly backed by temporary memory storage and cleared on restart. It may contain lock files, service sockets, systemd state and per-user runtime files.

| Path | Purpose |
|---|---|
| `/run/lock/` | Lock files |
| `/run/user/<UID>/` | Per-user runtime files and sockets |
| `/run/systemd/` | systemd runtime state |

```bash
ls -lah /run
ls -lah "/run/user/$(id -u)" 2>/dev/null
```
Do not use `/run` for long-term storage.
