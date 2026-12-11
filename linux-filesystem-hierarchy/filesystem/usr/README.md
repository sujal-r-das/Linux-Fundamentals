# `/usr` — Applications and shared resources 📦

Contains most user-space programs, libraries and shared resources installed by the distribution or package manager. It is not simply the home directory for users.

| Path | Typical contents |
|---|---|
| `/usr/bin/` | Most user commands and applications |
| `/usr/sbin/` | System administration utilities |
| `/usr/lib/` | Shared libraries and program support files |
| `/usr/share/` | Architecture-independent data |
| `/usr/share/man/` | Manual pages |
| `/usr/share/doc/` | Package documentation, when supplied |
| `/usr/include/` | Development headers, when installed |
| `/usr/local/` | Locally installed software |
| `/usr/local/bin/` | Locally installed commands |
| `/usr/src/` | Source trees, such as kernel headers, when installed |

```bash
command -v bash
command -v grep
ls /usr/bin | head
ls /usr/share/man
man hier
```

Use the package manager for distribution-installed files; avoid manually deleting files under `/usr`.
