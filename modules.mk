# Signed modules are copied unchanged by the AOSP RECOVERY module path.
TB328FU_RECOVERY_MODULE_NAMES := \
    sprd_wdt_fiq.ko \
    sprd_sip_svc.ko \
    sprd_systimer.ko \
    clk-sprd.ko \
    ums512-clk.ko \
    pinctrl-sprd.ko \
    pinctrl-sprd-sharkl5Pro.ko \
    sprd_hwspinlock.ko \
    spi-sprd-adi.ko \
    sprd-sc27xx-spi.ko \
    sc2730-regulator.ko \
    gpio-eic-sprd.ko \
    gpio-sprd.ko \
    gpio-pmic-eic-sprd.ko \
    sprd_pmic_syscon.ko \
    nvmem-sc27xx-efuse.ko \
    nvmem_sprd_efuse.ko \
    nvmem_sprd_cache_efuse.ko \
    sc27xx_typec.ko \
    mmc_hsq.ko \
    mmc_swcq.ko \
    sdhci-sprd.ko \
    phy-sprd-sharkl5Pro.ko \
    phy_sprd_commonphy.ko \
    i2c-sprd.ko \
    i2c-sprd-hw.ko \
    sprd_battery_info.ko \
    sc27xx_adc.ko \
    sc27xx_fuel_gauge.ko \
    bq2560x-charger.ko \
    musb_hdrc.ko \
    musb_sprd.ko \
    lcd_bias_adjust.ko \
    sprd_disp_pm_domain_sharkl3.ko \
    trusty-ipc.ko \
    sprd_soc_id.ko \
    apsys-dvfs.ko \
    trusty.ko \
    unisoc-iommu.ko \
    sprd-gsp.ko \
    sprd-drm.ko \
    hxchipset_hx83102_i2c.ko \
    pwm-sprd.ko \
    pwm_bl.ko \
    rtc-sc27xx.ko \
    exfat.ko \
    sprd_tcpm.ko \
    sprd-charger-manager.ko
BOARD_RECOVERY_KERNEL_MODULES := $(addprefix $(DEVICE_PATH)/prebuilt/modules/,$(TB328FU_RECOVERY_MODULE_NAMES))
BOARD_RECOVERY_KERNEL_MODULES_LOAD := $(BOARD_RECOVERY_KERNEL_MODULES)
