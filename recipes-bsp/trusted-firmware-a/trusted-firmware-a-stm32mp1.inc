TFA_DTS_PATH = "git/fdts"

COMPATIBLE_MACHINE:stm32mp15common = "^(stm32mp15common)$"

# Custom configuration
TFA_PLATFORM = "stm32mp1"
TFA_MBEDTLS = "1"
TFA_BUILD_TARGET = "all fip"
TFA_UBOOT = "1"
TFA_BUILD_PLAT = "${B}/stm32mp1/release"

EXTRA_OEMAKE:append:signed = " ${@bb.utils.contains('TFA_MBEDTLS', '1', 'TRUSTED_BOARD_BOOT=1', '', d)}"

EXTRA_OEMAKE:append = " \
    BL32=${STAGING_DIR_TARGET}${nonarch_base_libdir}/firmware/tee-header_v2.bin \
    BL32_EXTRA1=${STAGING_DIR_TARGET}${nonarch_base_libdir}/firmware/tee-pager_v2.bin \
    BL32_EXTRA2=${STAGING_DIR_TARGET}${nonarch_base_libdir}/firmware/tee-pageable_v2.bin \
    BL33=${DEPLOY_DIR_IMAGE}/u-boot/u-boot-nodtb.bin \
    BL33_CFG=${DEPLOY_DIR_IMAGE}/u-boot/u-boot.dtb \
    ARM_ARCH_MAJOR=7 \
    ARCH=aarch32 \
    AARCH32_SP=optee \
"

EXTRA_OEMAKE:append = " ${TFA_BOOT_DEVICE}"
EXTRA_OEMAKE:append:signed = " \
    GENERATE_COT=1 \
    ROT_KEY=${SECBOOT_SIGN_KEY} \
"

do_compile[depends] += "virtual/bootloader:do_deploy"
DEPENDS += "optee-os openssl-native"
DEPENDS:append:signed = " stm32mp-sign-tool-native"

do_deploy() {
    install -m 0644 ${TFA_BUILD_PLAT}/tf-a-${TFA_DTB_NAME}.stm32 ${DEPLOYDIR}/tf-a-${TFA_DTB_NAME}.stm32
    install -m 0644 ${TFA_BUILD_PLAT}/fip.bin ${DEPLOYDIR}/fip-${TFA_DTB_NAME}.bin
}

FILES:${PN} += "${FIRMWARE_DIR}/*.stm32"
