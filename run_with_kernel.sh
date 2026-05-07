#!/usr/bin/env bash


KERNEL_PATH="$1"
INITRD_PATH="$2"
DISK_PATH="$3"

set -ex

qemu-system-x86_64 \
-m 4G -smp 8 \
-drive file="$DISK_PATH",if=virtio,format=qcow2 \
-netdev user,id=net0,hostfwd=tcp::2222-:22 \
-device virtio-net-pci,netdev=net0 \
-device ich9-intel-hda -device hda-duplex \
-serial stdio \
-display gtk \
-kernel "$KERNEL_PATH" \
-initrd "$INITRD_PATH" \
-append "root=/dev/vda3 rw console=ttyS0" \
-enable-kvm
