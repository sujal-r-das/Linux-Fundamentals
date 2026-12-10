# Filesystem Concepts You Should Know

## 1. Absolute path

An absolute path starts from `/` and identifies a location independently of the current working directory.

```bash
cd /var/log
```

`/var/log` is an absolute path.

## 2. Relative path

A relative path is interpreted from the current working directory.

```bash
cd Documents
```

This attempts to enter a `Documents` directory inside the current directory.

## 3. Special path symbols

| Symbol | Meaning | Example |
|---|---|---|
| `/` | Root directory and path separator | `/etc/hosts` |
| `.` | Current directory | `./script.sh` |
| `..` | Parent directory | `cd ..` |
| `~` | Current user's home directory | `cd ~/Documents` |

## 4. Mounting

Mounting makes a filesystem accessible at a directory called a mount point. Linux can mount partitions, removable drives, network filesystems and other storage at locations inside the same directory tree.

For example, a USB drive may appear under `/media/<user>/<label>`. A manually mounted filesystem may use `/mnt`.

Inspect mounted filesystems with:

```bash
findmnt
```

Show filesystem space and mount points with:

```bash
df -h
```

## 5. Symbolic links

A symbolic link is a filesystem object that points to another path. It is similar to a shortcut, although its behaviour is defined by filesystem path resolution.

Inspect a link:

```bash
ls -l /bin
readlink -f /bin
```

On modern Ubuntu, `/bin` commonly resolves to `/usr/bin` because of the merged-`/usr` layout.

## 6. Virtual filesystems

Some directories expose information supplied by the running kernel rather than ordinary files stored on a disk.

- `/proc` exposes process and kernel information.
- `/sys` exposes device and kernel object information.
- `/dev` provides device interfaces.

These paths are still accessed using familiar commands such as `ls` and `cat`, but their contents and behaviour differ from ordinary disk files.

## 7. Permissions and ownership

Linux associates ownership and permissions with filesystem objects. Permissions determine which users can read, write or execute files and directories.

Inspect ownership and permissions:

```bash
ls -ld /etc /home /var/log
```

Do not change permissions on system directories as part of this learning exercise.

## 8. Filesystem space vs directory size

These commands answer different questions:

```bash
df -h
```

Shows space usage for mounted filesystems.

```bash
du -sh /var/log
```

Estimates the total disk space used by the selected directory.

A directory's reported size and a filesystem's available space are not interchangeable measurements.
