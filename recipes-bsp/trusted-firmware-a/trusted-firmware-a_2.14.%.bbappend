FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

require ${@'trusted-firmware-a-stm32mp1.inc' if 'stm32mp15common' in d.getVar('MACHINEOVERRIDES').split(':') else ''}

TFA_DTS_PATH = "${BP}/fdts"

SRC_URI:append:stm32mp157f-dk2 = " \
    file://${TFA_DTB_NAME}.dts;subdir=${TFA_DTS_PATH} \
    file://${TFA_DTB_NAME}-fw-config.dts;subdir=${TFA_DTS_PATH} \
"

TFA_INSTALL_TARGET = "tf-a-${TFA_DTB_NAME}.stm32 fip.bin"

EXTRA_OEMAKE:append = " \
    DTB_FILE_NAME=${TFA_DTB_NAME}.dtb \
"

do_deploy:append:signed() {
    stm32mp-sign-tool -v -k "${SECBOOT_SIGN_KEY}" \
        -i ${DEPLOYDIR}/tf-a-${TFA_DTB_NAME}.stm32 \
        -o ${DEPLOYDIR}/tf-a-${TFA_DTB_NAME}-signed.stm32 \
        -h ${DEPLOYDIR}/secureboot-pubkey-hash.bin
}
