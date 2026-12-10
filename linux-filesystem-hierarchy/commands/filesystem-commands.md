# Linux Filesystem Commands

Commands in this reference are focused on exploring the filesystem hierarchy. Examples use Ubuntu/Linux.

## 1. Check your current location

### `pwd`

**Purpose:** Prints the absolute path of the current working directory.

```bash
pwd
```

**Use:** Confirm where you are before running path-related commands.

## 2. List directory contents

### `ls`

**Purpose:** Lists files and directories.

```bash
ls /
ls /etc
```

### `ls -l`

**Purpose:** Displays a detailed listing, including permissions, ownership, size and modification time.

```bash
ls -l /
```

### `ls -a`

**Purpose:** Includes hidden entries whose names begin with a dot.

```bash
ls -la /home
```

### `ls -ld`

**Purpose:** Shows information about the directory itself instead of listing its contents.

```bash
ls -ld /bin /sbin /lib
```

## 3. Navigate through directories

### `cd`

**Purpose:** Changes the current working directory.

```bash
cd /etc
cd /var/log
cd /home
```

### `cd ..`

**Purpose:** Moves one level up to the parent directory.

```bash
cd ..
```

### `cd ~`

**Purpose:** Moves to the current user's home directory.

```bash
cd ~
```

## 4. Inspect system information files

### `cat /etc/os-release`

**Purpose:** Displays information about the installed Linux distribution.

```bash
cat /etc/os-release
```

### `cat /proc/cpuinfo`

**Purpose:** Displays processor information exposed by the kernel.

```bash
cat /proc/cpuinfo
```

### `cat /proc/meminfo`

**Purpose:** Displays memory information exposed by the kernel.

```bash
cat /proc/meminfo
```

## 5. Check filesystem storage

### `df -h`

**Purpose:** Displays filesystem space usage in human-readable units.

```bash
df -h
```

Useful columns include:
- `Size` — total filesystem size.
- `Used` — space currently used.
- `Avail` — space available to users.
- `Use%` — percentage of space used.
- `Mounted on` — location where the filesystem is accessible.

## 6. Check directory size

### `du -sh`

**Purpose:** Estimates the total space used by a directory.

```bash
du -sh /var/log
```

- `-s` gives a summary for the selected path.
- `-h` displays human-readable units.

## 7. Inspect mount points

### `findmnt`

**Purpose:** Displays mounted filesystems in a tree-like view.

```bash
findmnt
```

### `findmnt /`

**Purpose:** Shows the mount information associated with the root filesystem.

```bash
findmnt /
```

## 8. Inspect symbolic links

### `readlink -f`

**Purpose:** Resolves a path to its final target.

```bash
readlink -f /bin
readlink -f /sbin
readlink -f /lib
```

This is useful on Ubuntu systems where traditional paths may link into `/usr`.

## 9. Display a directory tree

### `tree -L 2`

**Purpose:** Displays a directory tree up to two levels deep.

```bash
tree -L 2 /
```

If `tree` is not installed on Ubuntu:

```bash
sudo apt update
sudo apt install tree
```

Use a limited depth when inspecting `/`; a full recursive listing can be very large.

## 10. Useful command combination

```bash
pwd
ls -la /
ls -la /home
ls -la /etc
ls -la /var/log
df -h
du -sh /var/log
findmnt
```

Run each command separately and observe the output before moving to the next one.
