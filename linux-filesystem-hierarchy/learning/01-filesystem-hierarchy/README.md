# Linux Filesystem Hierarchy

## 1. What is the Linux Filesystem Hierarchy?

The Linux Filesystem Hierarchy is the organized directory structure used to store and access files. It starts at `/` and branches into directories that have conventional responsibilities.

A path identifies the location of a file or directory. For example:

```text
/home/sujal/Documents/notes.txt
```

Read this path from left to right: start at `/`, enter `home`, then `sujal`, then `Documents`, and finally reach `notes.txt`.

## 2. Main filesystem tree

```text
/
├── bin/       Essential user command path (often linked to /usr/bin)
├── boot/      Bootloader files and Linux kernel images
├── dev/       Device files
├── etc/       System-wide configuration
├── home/      Regular users' home directories
├── lib/       Essential shared libraries (often linked into /usr)
├── media/     Automatic mount locations for removable media
├── mnt/       Temporary/manual mount point
├── opt/       Optional/add-on application software
├── proc/      Virtual process and kernel information
├── root/      Root user's home directory
├── run/       Runtime data since the current boot
├── sbin/      System administration command path
├── srv/       Data served by system services
├── sys/       Virtual device and kernel information
├── tmp/       Temporary files
├── usr/       User applications, utilities, libraries and shared data
└── var/       Variable data such as logs, caches and queues
```

This is a learning map, not a promise that every system will contain every directory in precisely the same form.

## 3. Important directories

| Directory | Main responsibility | Example |
|---|---|---|
| `/` | Root of the directory tree | `/etc/hostname` |
| `/home` | Personal files of regular users | `/home/sujal/Downloads` |
| `/etc` | System-wide configuration | `/etc/ssh/` |
| `/var` | Data that changes while the system runs | `/var/log/` |
| `/tmp` | Temporary files | `/tmp/test.txt` |
| `/usr` | Programs, libraries and shared resources | `/usr/bin/` |
| `/bin` | Traditional essential user commands | `ls`, `cp`, `cat` |
| `/sbin` | Traditional system administration commands | `fsck`, `reboot` |
| `/root` | Root administrator's home directory | `/root/` |
| `/boot` | Files needed during system startup | kernel and GRUB files |
| `/dev` | Device interfaces represented as files | `/dev/null` |
| `/proc` | Virtual view of processes and kernel information | `/proc/cpuinfo` |
| `/sys` | Virtual view of devices and kernel objects | `/sys/class/` |
| `/run` | Runtime state for the current boot | `/run/` |
| `/media` | Common mount location for removable media | USB drive mount |
| `/mnt` | Common temporary/manual mount location | manually mounted disk |
| `/opt` | Optional third-party software | `/opt/application/` |
| `/srv` | Data provided by services | website or FTP data |
| `/lib` | Essential shared libraries and kernel modules (layout varies) | library files |

## 4. How the directories work together

Consider a service running on a Linux server:

1. Its executable program may be installed under `/usr`.
2. Its system-wide configuration may be stored under `/etc`.
3. Its logs may be written under `/var/log`.
4. Runtime information such as a PID file or socket may be placed under `/run`.
5. Data that the service provides may be stored under `/srv` or another configured data path.

The exact paths depend on the application and distribution, but this example shows why the hierarchy is useful.

## 5. Ubuntu layout note

On modern Ubuntu installations, `/bin`, `/sbin` and `/lib` may be symbolic links into `/usr` (the merged-`/usr` layout). Therefore, do not assume that every traditional path is a separate physical directory.

## 6. Quick revision

- `/` — root of the complete directory tree.
- `/home` — regular users' personal directories.
- `/etc` — configuration.
- `/var` — changing data, including logs.
- `/tmp` — temporary files.
- `/usr` — applications, utilities, libraries and shared data.
- `/bin` and `/sbin` — traditional command locations.
- `/root` — root user's home.
- `/boot` — startup-related files.
- `/dev`, `/proc` and `/sys` — interfaces to devices and kernel/process information.
- `/run` — runtime data for the current boot.
