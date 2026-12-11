# 🧠 Commands: Process and kernel information

| Command | Purpose |
|---|---|
| `uname -a` | Kernel/system details |
| `uname -r` | Running kernel release |
| `ps aux` | Lists processes |
| `top` | Live process/resource view |
| `free -h` | Memory summary |
| `uptime` | Uptime and load averages |
| `lsmod` | Loaded kernel modules |
| `journalctl` | Reads systemd journal |

```bash
cat /proc/uptime
grep -E 'MemTotal|MemAvailable' /proc/meminfo
head /proc/cpuinfo
ls /sys/class/net
ls /sys/module | head
sudo journalctl -b -p warning
```

`/proc` and `/sys` expose kernel information. Some values are live and change while you inspect them.
