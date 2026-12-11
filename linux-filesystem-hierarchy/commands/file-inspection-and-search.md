# 🔎 Commands: Inspect and find files

| Command | Purpose | Example |
|---|---|---|
| `cat` | Prints a small text file | `cat /etc/hostname` |
| `less` | Reads long files page-by-page | `less /etc/fstab` |
| `head` | Beginning of a file | `head -n 20 /etc/passwd` |
| `tail` | End of a file | `tail -n 30 /var/log/syslog` |
| `grep` | Searches text | `grep -n nameserver /etc/resolv.conf` |
| `find` | Searches by name/type/location | `find /etc -name "*.conf"` |
| `file` | Identifies file type | `file /etc/hostname` |
| `stat` | Shows metadata | `stat /etc/hostname` |
| `readlink` | Inspects symbolic links | `readlink -f /bin` |
| `command -v` | Locates a command | `command -v bash` |

```bash
find /etc -maxdepth 2 -type f
find "$HOME" -type f -name "*.md"
grep -R "PermitRootLogin" /etc/ssh 2>/dev/null
file /etc/hostname
stat /etc/hostname
```
Avoid dumping sensitive files such as `/etc/shadow` or private keys.
