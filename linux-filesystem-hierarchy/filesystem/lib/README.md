# `/lib` — Essential shared libraries

Libraries provide reusable code programs need. Historically `/lib` held essential libraries and kernel modules for basic operation. On modern Ubuntu it commonly links into `/usr/lib` as part of merged-`/usr`.

```bash
ls -ld /lib
readlink -f /lib
ls /lib/modules 2>/dev/null
```

Do not manually delete libraries; doing so can break applications or system startup.
