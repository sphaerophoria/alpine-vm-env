# Quick and dirty VM setup scripts
* Download an alpine virt iso
* Run install.sh pointing to the iso and where you want the disk image
* Run run.sh looking at the disk image
* Download the matching kernel version
  * useful shell.nix provided here
* Install openssh, scp .config to the kernel dir
  * run scripts port forward localhost:2222 to the VM's ssh port
* make menuconfig
  * Remove SIG_KEY pointing to buildozer
  * Ideally we could re-use the alpine modules, but I couldn't get that to
    work.
  * Bake in any required modules
    * EXT4_FS
    * VIRTIO_BLK
* `make -j$(nproc) vmlinux`
* scp out the alpine ramdisk
* Run run_with_kernel.sh pointing to kernel, ramdisk, and disk image
