# `/bin` — Essential user commands

Traditionally contains commands needed for basic system use, such as `cat`, `cp`, `ls`, `mv` and `bash`. On modern Ubuntu it is commonly a symbolic link to `/usr/bin` (merged-`/usr` layout).

```bash
ls -lah /bin
ls -l /bin/ls
readlink -f /bin
command -v ls
```

Do not manually remove package-managed commands; use APT.
