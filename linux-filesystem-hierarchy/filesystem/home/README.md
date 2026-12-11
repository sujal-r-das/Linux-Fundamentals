# `/home` — Your personal workspace 🏠

Regular users usually have a directory under `/home`, such as `/home/alex`. It stores personal files and user-specific settings.

```text
/home/alex/
├── Desktop/ Documents/ Downloads/ Pictures/ Projects/
├── .bashrc       ← interactive Bash settings, aliases, functions
├── .profile      ← login-shell environment setup
├── .config/      ← many application preferences
└── .ssh/         ← SSH configuration and keys
```

A leading dot makes a name hidden in normal `ls` output. Keep SSH private keys private.

```bash
echo "$HOME"
pwd
ls -lah "$HOME"
du -sh "$HOME"
find "$HOME" -maxdepth 2 -type d
```
