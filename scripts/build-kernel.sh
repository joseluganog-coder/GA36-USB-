#!/bin/sh
# Build the GA36 kernel: sunxi_defconfig plus kernel/ga36.config. Runs inside the build container (./build.sh kernel).
set -eu
scripts/tree.sh prep linux
src=out/src/linux
# Register the experimental built-in driver, retaining the original NV3051D driver.
makefile="$src/drivers/gpu/drm/panel/Makefile"
line='obj-$(CONFIG_DRM_PANEL_NEWVISION_NV3051D) += jd9366-ga36mbv1-2.o'
grep -Fxq "$line" "$makefile" || printf '\n%s\n' "$line" >> "$makefile"
b=$PWD/out/build/linux
mkdir -p "$b" out/kernel
k() { make -C "$src" O="$b" ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- "$@"; }
k sunxi_defconfig
"$src/scripts/kconfig/merge_config.sh" -m -O "$b" "$b/.config" kernel/ga36.config
k olddefconfig
for opt in USB_CONFIGFS USB_CONFIGFS_ACM USB_CONFIGFS_MASS_STORAGE USB_CONFIGFS_F_FS USB_CONFIGFS_NCM USB_CONFIGFS_RNDIS IKCONFIG_PROC MODULES; do
    grep -qx "CONFIG_${opt}=y" "$b/.config" || { echo "Missing CONFIG_${opt}" >&2; exit 1; }
done
if grep -Eq '^CONFIG_USB_G_SERIAL=[ym]' "$b/.config"; then exit 1; fi
k -j"$(nproc)" zImage allwinner/sun8i-a33-gameconsole-r36s-ga36.dtb
cp "$b/arch/arm/boot/zImage" "$b/arch/arm/boot/dts/allwinner/sun8i-a33-gameconsole-r36s-ga36.dtb" out/kernel/

cp "$b/.config" out/kernel/kernel.config
