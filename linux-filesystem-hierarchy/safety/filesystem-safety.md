# Linux Filesystem Safety

The filesystem hierarchy includes important operating-system files. Exploring paths is safe when done carefully, but deleting or changing the wrong file can affect applications or prevent the system from working correctly.

## Important precautions

1. **Do not randomly delete system files.** Files under `/etc`, `/usr`, `/bin`, `/sbin`, `/lib` and `/boot` may be required by the operating system or installed applications.
2. **Do not experiment with destructive commands.** Avoid commands such as `rm -rf` on system paths.
3. **Do not assume every distribution is identical.** Directory layouts and symbolic links can vary by distribution and release.
4. **Inspect before acting.** Use `pwd`, `ls -l`, `readlink` and documentation to understand a path.
5. **Be careful with `/etc`.** Incorrect configuration changes can affect services or system startup.
6. **Do not manually remove boot files.** Kernel and bootloader files are managed by system tools and packages.
7. **Understand temporary storage.** `/tmp` may be cleaned automatically; it is not suitable for important long-term data.
8. **Treat virtual filesystems carefully.** `/proc` and `/sys` expose kernel information; some entries can affect live system behaviour if written to.
9. **Use `sudo` only when necessary.** Administrator privileges make it possible to change important system resources.
10. **Check available disk space before troubleshooting.** Use `df -h` and inspect relevant directories with `du`.

## Safe commands for this repository

These commands inspect information rather than intentionally changing system files:

```bash
pwd
ls -la /
ls -ld /etc /var /usr
df -h
du -sh /var/log
findmnt
readlink -f /bin
cat /etc/os-release
```

## Lab rule

The practical lab is observation-only. You do not need to delete, move, rename, edit or change permissions on any system file to complete it.
