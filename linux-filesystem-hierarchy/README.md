# 🐧 Linux Filesystem Hierarchy

> Explore Linux like a map: every directory has a job, and important files have a purpose.

This project mirrors the **shape** of the real Linux directory tree. Each directory has its own Markdown guide explaining what it stores, examples of important paths, why they matter, and commands to inspect them. The guides focus on Ubuntu; exact contents vary by release, packages, hardware and configuration.

## Start here
1. Read [filesystem-tree.md](filesystem-tree.md) for the overview.
2. Explore the guides under `filesystem/`.
3. Practise with the focused guides under `commands/`.
4. Follow [the hands-on filesystem tour](practical-labs/filesystem-tour.md).

## Project map
```text
linux-filesystem-hierarchy/
├── README.md
├── filesystem-tree.md
├── filesystem/
│   ├── bin/ boot/ dev/ etc/ home/ lib/
│   ├── media/ mnt/ opt/ proc/ root/ run/
│   ├── sbin/ srv/ sys/ tmp/ usr/ var/
├── commands/
├── practical-labs/
└── safety/
```

**Important:** `filesystem/` is a learning map, not a copy of your computer's actual `/` directory. Never publish password hashes, private SSH keys, tokens or credentials.
