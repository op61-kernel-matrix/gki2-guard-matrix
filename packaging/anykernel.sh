### AnyKernel3 Ramdisk Mod Script
## AK3 Team

properties() { '
kernel.string=GKI2 6.1.157 - KaliSU v17 - SuSFS 2.4.0
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
do.check_boot_version=1
device.name1=
device.name2=
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
keycheck.timeout=10
'; }

block=boot
is_slot_device=auto
ramdisk_compression=auto
patch_vbmeta_flag=auto
no_magisk_check=1

. tools/ak3-core.sh

kernel_version=$(cat /proc/version | awk -F '-' '{print $1}' | awk '{print $3}')
case "$kernel_version" in
    6.1*) gki2_supported=true ;;
    *) gki2_supported=false ;;
esac

ui_print " "
ui_print "KaliSU"
ui_print "OnePlus/OPPO"
ui_print "KaliSU Contributors"
ui_print "AK3 Team"
ui_print " "
ui_print "GKI2 6.1.157: $gki2_supported"
$gki2_supported || abort "This package requires a 6.1 GKI2 kernel."

split_boot
if [ -f "$SPLITIMG/ramdisk.cpio" ]; then
    unpack_ramdisk
    write_boot
else
    flash_boot
fi
