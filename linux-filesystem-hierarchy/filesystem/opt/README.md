# `/opt` — Optional application software

Often used for add-on or third-party software installed outside the distribution's standard package layout.

```text
/opt/vendor-app/
├── bin/
├── lib/
└── share/
```

The layout depends on the application. Inspect with `ls -lah /opt` and `du -sh /opt/* 2>/dev/null`.
