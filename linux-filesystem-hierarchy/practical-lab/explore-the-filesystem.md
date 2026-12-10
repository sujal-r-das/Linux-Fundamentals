# Practical Lab — Explore the Linux Filesystem

## Objective

Explore the main Linux directories, identify their purposes, and practise commands for checking paths, mounts and storage usage.

**Environment:** Ubuntu terminal  
**Type:** Read-only exploration  
**Estimated time:** 20–30 minutes

## Step 1 — Begin at `/`

```bash
cd /
pwd
ls -la
```

Observe:
- The output of `pwd` should show `/`.
- The listing shows the top-level directories.
- Hidden entries may also appear because `-a` is used.

## Step 2 — Explore user and configuration directories

```bash
ls -la /home
ls -la /etc
```

Observe:
- `/home` commonly contains directories for regular users.
- `/etc` contains system-wide configuration files and directories.

Read distribution information:

```bash
cat /etc/os-release
```

## Step 3 — Explore logs and temporary files

```bash
ls -la /var/log
ls -la /tmp
```

Observe:
- Log files and log directories under `/var/log`.
- Temporary working files under `/tmp`.

Do not delete files during this exercise.

## Step 4 — Explore installed program locations

```bash
ls -la /usr
ls /usr/bin | head
ls -ld /bin /sbin /lib
```

Resolve traditional paths:

```bash
readlink -f /bin
readlink -f /sbin
readlink -f /lib
```

On modern Ubuntu systems, these paths may resolve into `/usr`.

## Step 5 — Explore kernel and device information

```bash
ls /dev | head
cat /proc/meminfo
ls /sys/class
```

Understand:
- `/dev` provides device interfaces.
- `/proc` exposes process and kernel information.
- `/sys` exposes device and kernel object information.

## Step 6 — Explore boot and runtime locations

```bash
ls -la /boot
ls -la /run
```

`/boot` contains startup-related files. `/run` contains runtime data created during the current boot.

## Step 7 — Understand mount points

```bash
findmnt
findmnt /
ls -la /media
ls -la /mnt
```

Observe how mounted filesystems appear within the unified directory tree.

## Step 8 — Check storage usage

```bash
df -h
du -sh /var/log
```

Compare the purpose of each command:
- `df -h` reports usage and available space for mounted filesystems.
- `du -sh` estimates the size of a selected directory.

## Step 9 — Optional directory tree

If `tree` is available:

```bash
tree -L 2 /
```

If it is not available on Ubuntu:

```bash
sudo apt update
sudo apt install tree
```

## Record your observations

| Question | Your observation |
|---|---|
| What is the top-level directory? | |
| Where are regular users' home directories? | |
| Where are system-wide configuration files? | |
| Where are system logs commonly stored? | |
| What is the purpose of `/tmp`? | |
| What did `/bin` resolve to on your system? | |
| What does `df -h` display? | |
| What does `du -sh /var/log` display? | |

## Completion checklist

- [ ] I can explain the purpose of `/`.
- [ ] I can distinguish `/root` from `/`.
- [ ] I can identify `/home` and `/etc`.
- [ ] I can locate logs under `/var/log`.
- [ ] I understand why `/tmp` is used.
- [ ] I can explain the general purpose of `/usr`, `/bin` and `/sbin`.
- [ ] I know what `/dev`, `/proc` and `/sys` provide.
- [ ] I understand the purpose of `/boot` and `/run`.
- [ ] I can inspect mount points with `findmnt`.
- [ ] I can check filesystem space with `df -h`.
- [ ] I can estimate directory size with `du -sh`.
