DEVICE_PATH := device/lenovo/TB328FU
PRODUCT_BUILD_VENDOR_BOOT_IMAGE := false
PRODUCT_BUILD_VENDOR_IMAGE := false
PRODUCT_BUILD_INIT_BOOT_IMAGE := false
PRODUCT_PROPERTY_OVERRIDES += ro.adb.secure=0 ro.secure=0 service.adb.root=1
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery/root/init.recovery.usb.rc:recovery/root/init.recovery.usb.rc \
    $(DEVICE_PATH)/recovery/root/init.recovery.ums512_1h10.rc:recovery/root/init.recovery.ums512_1h10.rc \
    $(DEVICE_PATH)/prebuilt/modules/modules.load:recovery/root/lib/modules/modules.load
