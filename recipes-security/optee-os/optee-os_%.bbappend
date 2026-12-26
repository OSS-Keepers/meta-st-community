FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += "\
    file://0001-drivers-firewall-stm32_etzpc-remove-trace-when-rcc-m.patch \
"

COMPATIBLE_MACHINE:stm32mp15common = "^(stm32mp15common)$"

# Enable secure configuration
#EXTRA_OEMAKE += "CFG_RPMB_FS=y CFG_REE_FS=n"
EXTRA_OEMAKE += "CFG_IN_TREE_EARLY_TAS+=trusted_keys/f04a0fe7-1f5d-4b9b-abf7-619b85b4ce8c"
EXTRA_OEMAKE += "CFG_IN_TREE_EARLY_TAS+=pkcs11/fd02c9da-306c-48c7-a49c-bbd827ae86ee"
EXTRA_OEMAKE += "CFG_PKCS11_TA_HEAP_SIZE=131072"
#EXTRA_OEMAKE += "CFG_INSECURE=n"
EXTRA_OEMAKE += "CFG_STM32MP_REMOTEPROC=y"
EXTRA_OEMAKE += "CFG_STM32MP_PROVISIONING=n"

# These have to be disabled
#EXTRA_OEMAKE += "CFG_STM32_BSEC_WRITE=n"
