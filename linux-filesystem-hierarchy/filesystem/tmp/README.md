# `/tmp` — Temporary working files

Used by programs for temporary files and intermediate data. Cleanup policies vary; files may be removed at reboot or by scheduled cleanup.

```bash
mktemp
mktemp -d
ls -ld /tmp
```

Use unique temporary names. Do not store important documents here.
