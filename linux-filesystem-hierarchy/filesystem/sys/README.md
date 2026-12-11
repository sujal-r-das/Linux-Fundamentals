# `/sys` — Devices, drivers and kernel objects

A virtual filesystem (sysfs) exposing kernel objects, device relationships, drivers and some settings.

| Path | Information |
|---|---|
| `/sys/class/net/` | Network interfaces |
| `/sys/class/block/` | Block devices |
| `/sys/devices/` | Device hierarchy |
| `/sys/bus/` | Device buses and drivers |
| `/sys/module/` | Loaded kernel modules |
| `/sys/kernel/` | Kernel interfaces |

```bash
ls /sys/class/net
ls /sys/class/block
ls /sys/module | head
```

Some attributes are writable and can change device/kernel behavior. Do not edit them casually.
