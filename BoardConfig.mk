# SPDX-License-Identifier: Apache-2.0
# TB328FU only; values verified against this tablet and its captured v4 boot image.
DEVICE_PATH := device/lenovo/TB328FU
ALLOW_MISSING_DEPENDENCIES := true
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a75
TARGET_USES_64_BIT_BINDER := true
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_BOARD_PLATFORM := ums512
TARGET_BOOTLOADER_BOARD_NAME := ums512_1h10
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
# This device has a separate vendor partition, not /system/vendor.
TARGET_COPY_OUT_VENDOR := vendor

# The input below was source-built locally and hardware-tested; see provenance.
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
include $(DEVICE_PATH)/modules.mk
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_BOOTIMG_HEADER_VERSION := 4
BOARD_KERNEL_PAGESIZE := 4096
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8 androidboot.selinux=permissive tb328fu.twrp=1 reboot=s6 security=selinux enforcing=0
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_USES_RECOVERY_AS_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_AVB_ENABLE := false
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_USES_MKE2FS := true
BOARD_HAS_LARGE_FILESYSTEM := true

TARGET_SCREEN_WIDTH := 1200
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_DENSITY := 240
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TW_THEME := portrait_hdpi
TW_ROTATION := 0
TW_BRIGHTNESS_PATH := /sys/class/backlight/sprd_backlight/brightness
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 128
TW_NO_SCREEN_BLANK := true
TW_NO_SCREEN_TIMEOUT := true
TW_NO_HAPTICS := true
TW_NO_CPU_TEMP := true
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := en
TW_DEVICE_VERSION := TB328FU-dev1
TW_EXCLUDE_TWRPAPP := true
TW_EXCLUDE_SUPERSU := true
TW_EXCLUDE_MTP := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_INCLUDE_CRYPTO := false
TW_SKIP_ADDITIONAL_FSTAB := true
TW_TB328FU_EXPLICIT_PARTITIONS := true
TW_INCLUDE_CRYPTO_FBE := false
TW_NO_FLASH_CURRENT_TWRP := true
TW_INCLUDE_REPACKTOOLS := false
TW_INCLUDE_INJECTTWRP := false
TARGET_NO_RECOVERY_UPDATE_ENGINE := true
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true
TWRP_EVENT_LOGGING := true
# Upstream copies keystore_cli_v2 but omits part of its runtime dependency closure.
RECOVERY_LIBRARY_SOURCE_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.security.apc-ndk_platform.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.system.keystore2-V1-ndk_platform.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.keymint-V1-ndk_platform.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.secureclock-V1-ndk_platform.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/libkeymint_support.so
TW_USE_TOOLBOX := true
