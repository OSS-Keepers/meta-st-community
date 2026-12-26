FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

COMPATIBLE_MACHINE:stm32mp15common = "^(stm32mp15common)$"

KBRANCH = "v6.18/standard/base"

SRC_URI:append = " \
    file://stm32mp15;type=kmeta;destsuffix=stm32mp15 \
"

KCONF_AUDIT_LEVEL = "2"
KCONF_BSP_AUDIT_LEVEL = "1"

LINUX_KERNEL_TYPE = "base"

KERNEL_CLASSES:append = " kernel-fit-extra-artifacts"

#SRC_URI:append:stm32mp153 = " \
#    file://stm32mp153c.dts \
#    file://stm32mp153c-scmi.dtsi \
#"
#
#do_configure:prepend:stm32mp153() {
#    cp ${WORKDIR}/stm32mp153c.dts ${S}/arch/${ARCH}/boot/dts/st
#    cp ${WORKDIR}/stm32mp153c-scmi.dtsi ${S}/arch/${ARCH}/boot/dts/st
#}
