# 🌳 The Linux Filesystem Tree

Linux uses one unified directory tree. `/` is its top, called the **root directory**. Disks, partitions and network filesystems are attached somewhere below it through mount points.

```text
/                         ← root of the whole tree
├── bin/                  ← essential user commands
├── boot/                 ← kernel and bootloader files
├── dev/                  ← device interfaces
├── etc/                  ← system-wide configuration
├── home/                 ← regular users' home directories
├── lib/                  ← essential shared libraries
├── media/                ← removable-media mount points
├── mnt/                  ← temporary/manual mount points
├── opt/                  ← optional third-party software
├── proc/                 ← virtual process/kernel information
├── root/                 ← root administrator's home
├── run/                  ← runtime state since boot
├── sbin/                 ← system administration commands
├── srv/                  ← data served by services
├── sys/                  ← virtual device/kernel information
├── tmp/                  ← temporary files
├── usr/                  ← applications, libraries, shared data
└── var/                  ← logs, caches, queues, changing data
```

## Don't mix these up
- `/` is the top of the filesystem tree; `/root` is the root user's home directory.
- `/etc` is mainly configuration; `/var` is mainly changing data.
- `/proc` and `/sys` are virtual filesystems exposed by the kernel.
- `/home/alex` is an example regular user's home directory.

## Paths
| Type | Example | Meaning |
|---|---|---|
| Absolute | `/etc/hostname` | Starts at `/` |
| Relative | `Documents/notes.md` | Starts from current directory |
| Current | `.` | Current directory |
| Parent | `..` | Parent directory |
| Home | `~` | Current user's home |

## Explore
```bash
pwd                 # Where am I?
ls -lah /           # List root, including hidden entries
cd /etc             # Move into /etc
cd ..               # Move to parent
tree -L 2 /         # Show two levels (install tree if needed)
findmnt             # Show mounted filesystems
```
