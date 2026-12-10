# Linux Filesystem Hierarchy

**A practical Linux reference by Sujal Das**

The Linux filesystem is more than a collection of folders. Its hierarchy gives files, configuration, logs, applications, devices and runtime information predictable places in the system.

This repository explains the important directories, shows how they relate to one another, and provides read-only commands and a practical Ubuntu lab for exploring them.

> Start at `/`, understand the purpose of each path, and inspect before changing anything.

## Contents

- [Filesystem overview](00-START-HERE/overview.md)
- [Filesystem map](learning/01-filesystem-hierarchy/filesystem-map.md)
- [Directory reference](learning/01-filesystem-hierarchy/important-directories.md)
- [Filesystem concepts](learning/01-filesystem-hierarchy/filesystem-concepts.md)
- [Commands reference](commands/filesystem-commands.md)
- [Command script](commands/filesystem-commands.sh)
- [Practical lab](practical-lab/explore-the-filesystem.md)
- [Safety guidelines](safety/filesystem-safety.md)

## Repository structure

```text
linux-filesystem-hierarchy/
├── README.md
├── 00-START-HERE/
│   └── overview.md
├── learning/
│   └── 01-filesystem-hierarchy/
│       ├── README.md
│       ├── filesystem-map.md
│       ├── important-directories.md
│       └── filesystem-concepts.md
├── commands/
│   ├── filesystem-commands.md
│   └── filesystem-commands.sh
├── practical-lab/
│   └── explore-the-filesystem.md
└── safety/
    └── filesystem-safety.md
```

## Suggested learning order

1. Read the overview to understand the single-tree structure.
2. Study the map and directory reference.
3. Read the concepts section to understand mounts, paths and symbolic links.
4. Practise the commands one at a time.
5. Complete the lab and check off the learning outcomes.

## Environment

The examples primarily use Ubuntu and standard Linux command-line tools. Some paths, command locations and implementation details vary between distributions and releases. The examples are intended for exploration, not system modification.

## Author

**Sujal Das**  
B.Tech — KDK College of Engineering  
Linux | Shell Scripting | Git | AWS | DevOps

*Learning by understanding the system, practising commands and documenting useful concepts.*
