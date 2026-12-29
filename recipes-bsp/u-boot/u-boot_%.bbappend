FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:signed = " file://signed.cfg"

# Select the board DT (OF_UPSTREAM name, e.g. st/stm32mp157f-dk2)
EXTRA_OEMAKE:append:stm32mp15 = " DEVICE_TREE=${UBOOT_DEVICE_TREE}"

# TF-A packs U-Boot into the FIP as BL33 (u-boot-nodtb.bin) + BL33_CFG (u-boot.dtb)
do_deploy:append:stm32mp15() {
    install -d ${DEPLOYDIR}/u-boot
    install -m 0644 ${B}/u-boot-nodtb.bin ${DEPLOYDIR}/u-boot/u-boot-nodtb.bin
    install -m 0644 ${B}/u-boot.dtb ${DEPLOYDIR}/u-boot/u-boot.dtb
}
