# Brewboot

Bootable [Homebrew](https://brew.sh/)!

<img width="811" height="447" alt="Screenshot of a booted Linux system on a Virtual Terminal displaying a fastfetch output to it." src="https://github.com/user-attachments/assets/6bf46551-db7a-43ce-a056-d67ae334a782" />

This is a script that generates a """""bootable""""" homebrew-based disk image for... your amusement I guess?

## Building & Running

You need a Homebrew environment on your host so that it can be copied over to the disk, and you need certain packages to get it to actually load anything.

You'll need at least `glibc` and `bash` to boot it, but I'd recommend `uutils-coreutils` as well for actually using the system. Make sure to link the `glibc` package (this _will_ break your shell if you don't remove homebrew from `$PATH`.)

A kernel will also be necessary for direct boot, copy a precompiled kernel into this repositorie's directory with the `vmlinuz` name and it should be able to boot as long as it has virtio drivers.

After all that, run `build.sh` and it should generate the disk image, run `run.sh` to start a sample virtual machine.
