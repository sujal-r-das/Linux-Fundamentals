# `/etc` — The system's configuration cabinet ⚙️

Stores system-wide configuration for Linux and installed services. Administrators visit it for user, networking, SSH, package and service settings.

| Path | What it stores / controls |
|---|---|
| `/etc/os-release` | Distribution name/version |
| `/etc/hostname` | Configured hostname |
| `/etc/hosts` | Local hostname-to-IP mappings |
| `/etc/resolv.conf` | DNS resolver configuration; may be managed by a service |
| `/etc/passwd` | Account name, UID, GID, home and shell; normally not password hashes |
| `/etc/shadow` | Protected password hashes and aging data |
| `/etc/group` | Local group records |
| `/etc/fstab` | Persistent filesystem mount definitions |
| `/etc/sudoers` | Sudo authorization policy |
| `/etc/ssh/` | SSH client/server configuration, if installed |
| `/etc/apt/sources.list*` | APT repository definitions |
| `/etc/systemd/` | Systemd configuration and unit overrides |
| `/etc/cron.d/` | System cron job definitions |
| `/etc/netplan/` | Netplan network config on Ubuntu systems using it |

## Inspect it
```bash
cat /etc/os-release
cat /etc/hostname
cat /etc/hosts
getent passwd
getent group
ls -lah /etc/ssh
ls -lah /etc/apt
```

`/etc/shadow` is sensitive; never publish its contents. Use `sudo visudo` for sudo policy edits. Back up configuration before changing it.
