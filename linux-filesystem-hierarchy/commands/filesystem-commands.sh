#!/usr/bin/env bash
# Linux Filesystem Hierarchy — read-only exploration
# These commands inspect paths; they do not intentionally modify system files.

set -u

section() {
    printf '\n========================================\n'
    printf '%s\n' "$1"
    printf '========================================\n'
}

section "Current working directory"
pwd

section "Top-level filesystem directories"
ls -la /

section "Important directory entries"
ls -ld / /home /etc /var /tmp /usr /bin /sbin /root /boot /dev /proc /sys /run /media /mnt /opt /srv /lib 2>/dev/null

section "Distribution information"
cat /etc/os-release

section "Filesystem space"
df -h

section "Root filesystem mount"
if command -v findmnt >/dev/null 2>&1; then
    findmnt /
else
    echo "findmnt is not available."
fi

section "Log directory size"
du -sh /var/log 2>/dev/null || echo "Could not read /var/log."

section "Traditional command path targets"
for path in /bin /sbin /lib; do
    if [ -e "$path" ]; then
        printf '%s -> ' "$path"
        readlink -f "$path"
    fi
done

section "Optional directory tree"
if command -v tree >/dev/null 2>&1; then
    tree -L 2 /
else
    echo "tree is not installed."
    echo "On Ubuntu, install it with: sudo apt install tree"
fi

section "Finished"
echo "Exploration complete. No system files were intentionally changed."
