#!/usr/bin/env bash

set -x

flatpak run "--command=qemu-system-$(arch)" org.virt_manager.virt-manager \
  -kernel ./vmlinuz \
  -accel kvm \
  -drive file=rootfs.img,if=virtio \
  -append "root=/dev/vda rootwait ignore_loglevel debug udev.log_priority=8 loglevel=8 option.debug=Y init=/bin/sh" \
  -m 4G
