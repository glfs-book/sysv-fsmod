# SysV-FSMod
This is a third-party Linux kernel module for the SysV filesystem, supporting
3b1, CITX, pc7300, and Safari 4 (S4). The repository this one is
[based off of](https://github.com/dgesswein/s4-3b1-pc7300) and its forks have
been abandoned. The kernel source has changed and so has the general ecosystem.
Usually for every minor kernel release (7.2 -> 7.3), it means another fix is
required. This repository aims to update frequently to counteract this and to
better help reduce the load on Supplemental Linux From Scratch, needing a
bigger and bigger patchset.

Once installed, you can mount a file system image via:
```Bash
mount -t sysv -o loop <fs-image-file> <mountpoint>
```

## Components beyond just the kernel module
This project provides tools for the AT&T UNIX-PC 3B1, CITX, PC-7300, and
"Safari 4" in regards to disks, disk images, and filesystems.

This also provides the `libs4` library, providing access to volume image files
and file systems. The tools utilize `libs4`. You can create software using
`libs4` via the `s4d.h` and `s4fixed.h` header files.

The following are the tools provided:

- s4date: A `date(1)` that starts in 2000 instead of 1900, from SVR2 source.
- s4disk: A tool to inspect volume images, similar to `iv -t` on the real
          machine.
- s4dump: A hex/ascii dumper tuned for dumping vol and FS files.
- s4export: A tool to export a filesystem from a volume to a mountable FS image
            file.
- s4fs: A tool for exploring FS image files (not very deeply).
- s4fsck: SVR2 FSCK modified to work on possibly byte-swapped FS file.
- s4import: A tool to merge a FS file into a volume image.
- s4merge: A tool for merging multiple extracted volume images into one,
           block by block.
- s4mkfs: SVR2 MKFS modified to generate a file and handle byte-swapping.
- s4test: Whatever little test was needed most recently (may be removed).
- s4vol: A tool for deeper futzing with volume files.
