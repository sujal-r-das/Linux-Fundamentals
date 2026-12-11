# 🧪 Practical Lab: Take a Tour of the Linux Filesystem

## Mission
Explore an Ubuntu filesystem and identify where configuration, user data, logs, commands, devices and kernel information live. The first steps are read-only.

### 1. Find your starting point
```bash
whoami
pwd
echo "$HOME"
ls -lah /
```
Checkpoint: identify `/home`, `/etc`, `/var`, `/usr`, `/tmp` and `/boot`.

### 2. Visit the configuration cabinet
```bash
cat /etc/os-release
cat /etc/hostname
cat /etc/hosts
ls -lah /etc/apt
```
Checkpoint: which file contains the hostname? Where are APT sources configured?

### 3. Inspect user and group information
```bash
id
getent passwd "$(whoami)"
getent group
```
Checkpoint: find your UID, primary GID and home directory. Do not print `/etc/shadow`.

### 4. Explore logs and changing data
```bash
ls -lah /var/log
sudo journalctl -n 20 --no-pager
df -hT
```
Checkpoint: how are logs different from free disk space?

### 5. Locate commands and libraries
```bash
command -v bash
command -v ls
ls -ld /bin /sbin /lib
readlink -f /bin
```
Checkpoint: where do `/bin` and `/sbin` resolve on your Ubuntu machine?

### 6. Inspect devices and virtual filesystems
```bash
lsblk -f
ls /sys/class/net
cat /proc/uptime
grep MemAvailable /proc/meminfo
ls /dev/null /dev/zero
```
Checkpoint: which paths expose live kernel/device information?

### 7. Understand mounts and storage
```bash
findmnt
df -hT
du -sh "$HOME"
```
Checkpoint: explain `findmnt`, `df` and `du`.

### 8. Create a safe practice tree in your home
```bash
mkdir -p ~/filesystem-practice/{notes,logs,backup}
printf 'I explored the Linux filesystem.\n' > ~/filesystem-practice/notes/summary.txt
cp ~/filesystem-practice/notes/summary.txt ~/filesystem-practice/backup/
find ~/filesystem-practice -maxdepth 3 -type f -print
tree ~/filesystem-practice
```
Optional cleanup: `rm -r ~/filesystem-practice` (only after checking the exact path).

## Quick challenge
1. Where would you inspect the hostname?
2. Where are system logs commonly stored?
3. Where do regular users keep personal files?
4. What does `/proc/meminfo` show?
5. What does `readlink -f /bin` reveal?
6. Which command lists partitions and filesystem types?
7. Why is `/root` different from `/`?
8. Why should private SSH keys never be committed to GitHub?

## Safety
Do not edit `/etc`, delete `/boot` files, write to disk devices in `/dev`, or change `/sys` attributes during this lab.
