# 🧭 Commands: Navigate and list

| Command | What it does | Example |
|---|---|---|
| `pwd` | Prints current directory | `pwd` |
| `ls` | Lists contents | `ls /etc` |
| `ls -l` | Long listing with ownership/permissions | `ls -l /var/log` |
| `ls -a` | Includes hidden names | `ls -a ~` |
| `ls -lah` | Long, hidden, human-readable | `ls -lah /` |
| `cd` | Changes directory | `cd /etc` |
| `cd ..` | Parent directory | `cd ..` |
| `cd ~` | Home directory | `cd ~` |
| `tree` | Directory tree | `tree -L 2 /etc` |

```bash
pwd
ls -lah /
cd /etc
pwd
ls -lah
cd ..
```
Install `tree` on Ubuntu if needed: `sudo apt update && sudo apt install tree`.
