# Copyright (C) 2025-2026 OrangeFox Recovery Project
# Copyright (C) 2026 chkndrp
# SPDX-License-Identifier: GPL-3.0-only

# Inherit from these core configurations
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit from common TWRP configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Import OrangeFox specifics
$(call inherit-product, device/xiaomi/flute/fox_flute.mk)

# Inherit from device configuration
$(call inherit-product, device/xiaomi/flute/device.mk)

PRODUCT_DEVICE := flute
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi Pad 2 Pro / Poco Pad M1
PRODUCT_MANUFACTURER := $(PRODUCT_BRAND)
PRODUCT_NAME := twrp_$(PRODUCT_DEVICE)

# TWRP - Specifics
TW_DEFAULT_LANGUAGE     := en
TW_USE_TOOLBOX          := true
TW_INCLUDE_NTFS_3G      := true
TW_INCLUDE_RESETPROP    := true
TW_INCLUDE_LIBRESETPROP := true
TW_MAX_BRIGHTNESS       := 2047
TW_DEFAULT_BRIGHTNESS   := 1024
TW_EXTRA_LANGUAGES      := true
TW_EXCLUDE_APEX         := true
TW_INCLUDE_FASTBOOTD    := true
TWRP_INCLUDE_LOGCAT     := true
TW_INCLUDE_PYTHON       := true
TW_NO_SCREEN_BLANK      := true
TW_NO_HAPTICS           := true
TW_FRAMERATE            := 120

TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true

# TWRP - GUI offsets
TW_X_OFFSET := 260
TW_W_OFFSET := -520

# TWRP - Modules
TW_LOAD_VENDOR_MODULES += "
TW_LOAD_VENDOR_MODULES += panel_event_notifier.ko
TW_LOAD_VENDOR_MODULES += xiaomi_touch.ko
TW_LOAD_VENDOR_MODULES += focaltech_ft8208.ko
TW_LOAD_VENDOR_MODULES += nt36532_spi.ko
TW_LOAD_VENDOR_MODULES += adsp_loader_dlkm.ko
TW_LOAD_VENDOR_MODULES += qti_battery_charger.ko
TW_LOAD_VENDOR_MODULES += camera.ko
TW_LOAD_VENDOR_MODULES += dwc3-msm.ko
TW_LOAD_VENDOR_MODULES += "

# TWRP - Paths
TW_CUSTOM_CPU_TEMP_PATH := \
    "/opt/cpu_temp"

TW_BRIGHTNESS_PATH := \
    "/sys/class/backlight/panel0-backlight/brightness"

# TWRP - Crypto
TW_INCLUDE_CRYPTO               := true
TW_INCLUDE_CRYPTO_FBE           := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
