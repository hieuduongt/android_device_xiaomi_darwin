#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from darwin device.
$(call inherit-product, device/xiaomi/darwin/device.mk)

PRODUCT_DEVICE := darwin
PRODUCT_NAME := lineage_darwin
PRODUCT_BRAND := POCO
PRODUCT_MODEL := 2609CPC5FG
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_SYSTEM_NAME := darwin_global
PRODUCT_SYSTEM_DEVICE := darwin

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="darwin_global-user 16 BP2A.250605.031.A3 OS3.0.308.0.WETMIXM release-keys" \
    BuildFingerprint=POCO/darwin_global/darwin:16/BP2A.250605.031.A3/OS3.0.308.0.WETMIXM:user/release-keys \
    DeviceName=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
