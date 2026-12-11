# `/var` — Data that changes over time 📈

Stores variable data that grows or changes while Linux and its services run. Important for troubleshooting and disk-usage investigations.

| Path | Typical contents / purpose |
|---|---|
| `/var/log/` | System and application logs |
| `/var/log/syslog` | General messages on Ubuntu systems using rsyslog |
| `/var/log/auth.log` | Authentication events when configured |
| `/var/log/dpkg.log` | Package actions recorded by dpkg |
| `/var/log/apt/` | APT history and terminal logs |
| `/var/cache/` | Re-creatable cached data |
| `/var/cache/apt/archives/` | Downloaded package archives when retained |
| `/var/lib/` | Persistent application/service state |
| `/var/lib/dpkg/` | Package database and state |
| `/var/spool/` | Queued work such as print/mail jobs |
| `/var/tmp/` | Temporary files expected to last longer than `/tmp` |
| `/var/www/` | Common web document root, if configured |
| `/var/backups/` | Backups created by some system tools |

```bash
ls -lah /var
ls -lah /var/log
sudo journalctl -n 30 --no-pager
sudo tail -n 50 /var/log/syslog
sudo du -sh /var/* 2>/dev/null
```

Specific log files depend on installed services and logging configuration. `journalctl` reads the systemd journal when journald is used.
