# SPDX-License-Identifier: Apache-2.0
# GApps for X663 (arm64, Android 12.1)

PRODUCT_PACKAGES += \
    PrebuiltGmsCoreSc \
    AndroidPlatformServices \
    Phonesky \
    GoogleServicesFramework \
    GoogleContactsSyncAdapter \
    GoogleCalendarSyncAdapter

# Shared libraries
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/lib/libjni_latinimegoogle.so:system/lib/libjni_latinimegoogle.so \
    vendor/gapps/arm64/proprietary/lib64/libgdx.so:system/lib64/libgdx.so \
    vendor/gapps/arm64/proprietary/lib64/libjni_latinimegoogle.so:system/lib64/libjni_latinimegoogle.so

# Framework libraries
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/framework/com.google.android.maps.jar:system/framework/com.google.android.maps.jar \
    vendor/gapps/arm64/proprietary/framework/com.google.android.dialer.support.jar:system/framework/com.google.android.dialer.support.jar

# Static framework overlay
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/overlay/GmsCoreOverlay.apk:system/overlay/GmsCoreOverlay.apk

# Permissions
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/etc/permissions/NikGapps-privapp-permissions-google.xml:system/etc/permissions/NikGapps-privapp-permissions-google.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/NikGapps-split-permissions-google.xml:system/etc/permissions/NikGapps-split-permissions-google.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/NikGapps-privapp-permissions-google-p.xml:system/etc/permissions/NikGapps-privapp-permissions-google-p.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/NikGapps-privapp-permissions-google-se.xml:system/etc/permissions/NikGapps-privapp-permissions-google-se.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.google.android.dialer.support.xml:system/etc/permissions/com.google.android.dialer.support.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.google.android.gms.xml:system/etc/permissions/com.google.android.gms.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.android.vending.xml:system/etc/permissions/com.android.vending.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.google.android.gsf.xml:system/etc/permissions/com.google.android.gsf.xml

# fs-verity certificates
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/etc/security/fsverity/gms_fsverity_cert.der:system/etc/security/fsverity/gms_fsverity_cert.der \
    vendor/gapps/arm64/proprietary/etc/security/fsverity/play_store_fsi_cert.der:system/etc/security/fsverity/play_store_fsi_cert.der

# Default runtime permissions
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/etc/default-permissions/default-permissions-nikgapps.xml:system/etc/default-permissions/default-permissions-nikgapps.xml

# System config
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/etc/sysconfig/d2d_cable_migration_feature.xml:system/etc/sysconfig/d2d_cable_migration_feature.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google_build.xml:system/etc/sysconfig/google_build.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/NikGapps-google-hiddenapi-package-whitelist.xml:system/etc/sysconfig/NikGapps-google-hiddenapi-package-whitelist.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/pixel_experience_2017.xml:system/etc/sysconfig/pixel_experience_2017.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google.xml:system/etc/sysconfig/google.xml

# Firmware
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/etc/firmware/music_detector.descriptor:system/etc/firmware/music_detector.descriptor \
    vendor/gapps/arm64/proprietary/etc/firmware/music_detector.sound_model_tflite:system/etc/firmware/music_detector.sound_model_tflite \
    vendor/gapps/arm64/proprietary/etc/firmware/music_detector.sound_model_2:system/etc/firmware/music_detector.sound_model_2 \
    vendor/gapps/arm64/proprietary/etc/firmware/music_detector.sound_model:system/etc/firmware/music_detector.sound_model
