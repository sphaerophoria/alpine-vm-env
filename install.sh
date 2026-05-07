#!/usr/bin/env bash


ISO="$1"
DISK_PATH="$2"
DISK_SIZE="$3"

set -ex

qemu-img create -f qcow2 "$DISK_PATH" "$DISK_SIZE"

qemu-system-x86_64 \
-m 4G -smp 8 \
-drive file="$DISK_PATH",if=virtio,format=qcow2 \
-cdrom "$ISO" \
-boot order=d \
-netdev user,id=net0,hostfwd=tcp::2222-:22 \
-device virtio-net-pci,netdev=net0 \
-display gtk \
-enable-kvm
