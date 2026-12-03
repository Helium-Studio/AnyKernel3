### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers

### AnyKernel setup
# global properties
properties() { '
kernel.string=Zundamon Kernel by Helium_Studio
do.devicecheck=1
do.cleanup=1
device.name1=raphael
device.name2=raphaelin
'; } # end properties

### AnyKernel install
# boot shell variables
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
NO_BLOCK_DISPLAY=1;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;
. tools/ak3-custom.sh;

# dtb merge
merge_dtb;
## end dtb merge

# boot install
split_boot;
patch_custom_cmdline;
flash_boot;
## end boot install

# dtbo install
flash_generic dtbo;
## end dtbo install

# prop patch
patch_prop;
## end prop patch

# cache clean
clean_cache;
## end cache clean
