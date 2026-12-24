#
# Copyright (C) 2026 The petalOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# petal variant of the darwin build: lineage base + petal extras.
$(call inherit-product, device/xiaomi/darwin/lineage_darwin.mk)

TARGET_BOOTANIMATION := vendor/lineage/bootanimation/petal.zip

# GmsCompat (sandboxed Google Play Services).
PRODUCT_PACKAGES += \
    GmsCompat \
    GmsCompatLib \
    GmsCompatConfig

$(call inherit-product, vendor/petal/network-location.mk)
$(call inherit-product, vendor/petal/apps/PetalSettings/settings.mk)
$(call inherit-product, vendor/petal/apps/PetalServices/services.mk)

PRODUCT_PACKAGES += \
    PetalHub \
    FontCommissionerOverlay
PRODUCT_COPY_FILES += vendor/petal/overlays/petal_config.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/overlay/config/config.xml

$(call inherit-product, vendor/petal/apps/Proton4A/integration/Proton4A.mk)

PRODUCT_PACKAGES += \
    PetalAdvanced \
    petal-blocklist.sh \
    PetalDepth \
    Catback \
    PetalCam \
    PetalPower \
    PetalTunerStub \
    PetalAppCenterApks \
    PetalAssistantStub

$(call inherit-product, vendor/petal/apps/PetalAssistant/integration/PetalAssistant.mk)

PRODUCT_PACKAGES += \
    PetalMusic
PRODUCT_DEXPREOPT_SPEED_APPS += PetalMusic GmsCompat

PRODUCT_SYSTEM_PROPERTIES += \
    pm.dexopt.install=speed

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    persist.device_config.activity_manager.max_cached_processes=48

PRODUCT_PACKAGES += \
    PetalAgeVerStub \
    virtual_camera
$(call soong_config_set,vdm,virtual_camera_service_enabled,true)
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += vendor/petal/sepolicy

PRODUCT_NAME := petal_darwin
