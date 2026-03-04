#!/usr/bin/env bash

set -x

fallocate -l 20G rootfs.img
mkfs.ext4 rootfs.img

TMP_MOUNT="$(mktemp -d)"
trap 'sudo umount $TMP_MOUNT; rm -r $TMP_MOUNT' EXIT

sudo bash <<EOF
set -x
mount ./rootfs.img "$TMP_MOUNT"
mkdir -p "$TMP_MOUNT/home/linuxbrew"
cp -r /home/linuxbrew/.linuxbrew "$TMP_MOUNT/home/linuxbrew"
ln -sf "/home/linuxbrew/.linuxbrew/bin" "$TMP_MOUNT/bin"
ln -sf "/home/linuxbrew/.linuxbrew/sbin" "$TMP_MOUNT/sbin"
ln -sf "/home/linuxbrew/.linuxbrew/etc" "$TMP_MOUNT/etc"
ln -sf "/home/linuxbrew/.linuxbrew/include" "$TMP_MOUNT/include"
ln -sf "/home/linuxbrew/.linuxbrew/lib" "$TMP_MOUNT/lib"
ln -sf "/home/linuxbrew/.linuxbrew/lib" "$TMP_MOUNT/lib64"
ln -sf "/home/linuxbrew/.linuxbrew/opt" "$TMP_MOUNT/opt"
ln -sf "/home/linuxbrew/.linuxbrew/var" "$TMP_MOUNT/var"
umount ./rootfs.img "$TMP_MOUNT"
EOF
