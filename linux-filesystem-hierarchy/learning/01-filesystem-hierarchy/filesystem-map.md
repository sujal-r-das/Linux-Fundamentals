# Linux Filesystem Map

## Main directory map

```text
                                  /
                                  |
       +------------+-------------+-------------+-------------+
       |            |             |             |             |
     /home         /etc          /var          /tmp          /usr
       |            |             |             |             |
   User files   Configuration   Logs/cache   Temporary    Programs,
                               and queues      files       libraries,
                                                            shared data
                                                               |
                                                     +---------+---------+
                                                     |                   |
                                                  /usr/bin            /usr/lib
                                                  Commands            Libraries

Other important paths
---------------------
/boot   → Startup-related files, such as kernel images and bootloader data
/dev    → Device interfaces represented as files
/proc   → Virtual process and kernel information
/sys    → Virtual device and kernel information
/run    → Runtime state for the current boot
/media  → Common mount location for removable media
/mnt    → Common temporary/manual mount point
/opt    → Optional or add-on application software
/srv    → Data provided by services
/bin    → Traditional essential user command path
/sbin   → Traditional system administration command path
/root   → Home directory of the root administrator
```

## Example: troubleshooting a web service

```text
Application executable  → /usr/...
Service configuration   → /etc/...
Service logs            → /var/log/...
Runtime state           → /run/...
Website/service data    → configured data path, possibly /srv/...
```

The paths above are common conventions. A particular service may use different configured locations.

## Remember

The map shows conventional purposes, not strict boundaries. Always check the documentation and configuration of the software you are working with.
