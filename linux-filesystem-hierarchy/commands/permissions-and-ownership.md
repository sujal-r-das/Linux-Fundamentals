# 🔐 Commands: Permissions and ownership

Linux objects have an owner user, owner group and permission bits. `r` = read, `w` = write, `x` = execute for files or traverse/search for directories.

```text
-rw-r--r-- 1 alex alex 120 Dec 10 notes.txt
│└─┬─┘       │   └─ group
│ │         └───── owner
└─ file type + permissions
```

| Command | Purpose | Example |
|---|---|---|
| `ls -l` | Shows permissions and ownership | `ls -l /etc/hostname` |
| `stat` | Detailed metadata | `stat file.txt` |
| `id` | User/group IDs | `id` |
| `chown` | Changes owner/group | `sudo chown alex:alex file.txt` |
| `chmod` | Changes permissions | `chmod 640 file.txt` |
| `umask` | Shows default permission mask | `umask` |
| `namei -l` | Permissions along a path | `namei -l /etc/ssh/ssh_config` |

```bash
ls -l file.txt
chmod 640 file.txt
chmod u+x script.sh
id
namei -l /etc/hosts
```

Avoid `chmod -R 777`; it grants everyone broad access and is rarely a good fix.
