FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

unset KBUILD_DEFCONFIG

RT_PATCH = "patch-6.6.144-rt76.patch.xz"

SRC_URI:append = " \
https://cdn.kernel.org/pub/linux/kernel/projects/rt/6.6/older/${RT_PATCH};name=rt \
file://defconfig \
file://0001-add-hmx-device-tree.patch \
file://0001-Add-Kinetic-KTD2026-2027-LED-driver.patch \
file://0002-Set-I2C1-for-imx8mp-var-dart.dtsi-to-lower-clock-fre.patch \
file://0003-tcan4x5x-backport-m_can-driver-from-kernel-6.12.20.patch \
file://0004-tcan114x-add-driver-with-normal-standby-sleep-mode.patch \
file://0005-marvell-88q2xxx-with-correct-initialization.patch \
file://0018-power-reset-gpio-poweroff-add-force-mode.patch  \
file://0022-gpio-keys-make-disabled-keys-not-wake-system.patch  \
file://0030-gpio-pca953x-driver-minimize-error-print-out.patch \
file://0031-hmx-m7-regress-back-to-safe-memory-address-for-watchdog.patch \
file://0032-scsi-core-validate-mode-sense-lengths-in-scsi_cdl_enable.patch \
"
SRC_URI[rt.sha256sum] = "efc4ca86858a3d7b74b8501a26281cca687a71819abcea38f54ecda7440bf5b2"

SRCBRANCH = "6.6-2.2.x-imx_var01"
SRC_URI = "${KERNEL_SRC};branch=${SRCBRANCH}"
SRCREV = "3540d5c167a1aac366a60a1043cbe18b8e549eae"

LINUX_VERSION = "6.6.157"
LINUX_VERSION_EXTENSION = "-var-lts-next"

COMPATIBLE_MACHINE = "(imx8mp-var-dart-hmx1)"
