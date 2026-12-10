# Start Here — Understanding the Linux Filesystem

## 1. What is a filesystem?

A filesystem is the method an operating system uses to organize, store, name and retrieve files on a storage device. It defines how files and directories are arranged and how information about them is maintained.

Linux supports multiple filesystem types, such as ext4, XFS, Btrfs and others. The filesystem type describes how data is stored; the Filesystem Hierarchy Standard (FHS) describes the conventional organization of directories.

## 2. The Linux directory tree

Linux presents files through one unified directory tree. The top of this tree is `/`, called the root directory.

Unlike a drive-letter layout, paths in Linux begin from the same root. Separate disks, partitions, network shares and other filesystems can be attached at directories within this tree. This is called mounting.

```text
                         /
            _____________|______________
           /       /     |      \        \
        /home    /etc   /var   /usr     /tmp
          |       |      |      |         |
       User     Config  Logs  Programs  Temporary
       files    files   Cache Libraries files
```

## 3. Directory vs root user

These names are easy to confuse:

- `/` — the root of the complete filesystem tree.
- `/root` — the home directory of the administrator account named `root`.
- `/home/sujal` — an example of a regular user's home directory.

They have different purposes and permissions.

## 4. Why a hierarchy is useful

- **Consistency:** administrators and software can expect configuration, logs and program files in conventional locations.
- **Organization:** personal data, system configuration and changing application data are separated.
- **Administration:** logs and configuration can be inspected in known locations while troubleshooting.
- **Permissions:** access to system files can be restricted separately from regular user data.
- **Mounting:** storage devices and network filesystems can be made available at selected directories.

## 5. Important paths to learn first

| Path | What to remember |
|---|---|
| `/` | Beginning of the complete tree |
| `/home` | Regular users' home directories |
| `/etc` | System-wide configuration |
| `/var` | Changing data, including logs |
| `/tmp` | Temporary files |
| `/usr` | Applications, utilities and shared resources |
| `/bin` | Traditional essential command location |
| `/sbin` | Traditional system command location |
| `/root` | Root administrator's home directory |

## 6. A useful mental model

Think of `/` as the main building and the directories below it as rooms with different responsibilities. A log file belongs in a log location, configuration belongs in a configuration location, and a user's project belongs in their home directory.

This is a general convention, not a rule that every application must follow in exactly the same way.

## 7. Before you begin

Use commands such as `pwd`, `ls`, `cd`, `df` and `du` to observe the filesystem. This guide does not require deleting, moving or editing system files.
