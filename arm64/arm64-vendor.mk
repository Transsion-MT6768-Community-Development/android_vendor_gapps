# SPDX-License-Identifier: Apache-2.0
# GApps for X663 (arm64, Android 13 / crDroid 13)

PRODUCT_PACKAGES += \
    PrebuiltGmsCore \
    ConfigUpdater \
    GoogleExtServices \
    Phonesky \
    GoogleServicesFramework \
    GoogleContactsSyncAdapter \
    GoogleCalendarSyncAdapter \
    GoogleExtShared \
    PlayStoreOverlay

# Framework libraries and runtime files
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/proprietary/etc/permissions/android.ext.services.xml:system/etc/permissions/android.ext.services.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.google.android.dialer.framework.xml:system/etc/permissions/com.google.android.dialer.framework.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.google.android.dialer.support.xml:system/etc/permissions/com.google.android.dialer.support.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/com.google.android.maps.xml:system/etc/permissions/com.google.android.maps.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-cn.xml:system/etc/permissions/privapp-permissions-google-cn.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-cs.xml:system/etc/permissions/privapp-permissions-google-cs.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-ms.xml:system/etc/permissions/privapp-permissions-google-ms.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-mu.xml:system/etc/permissions/privapp-permissions-google-mu.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-os.xml:system/etc/permissions/privapp-permissions-google-os.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-ou.xml:system/etc/permissions/privapp-permissions-google-ou.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-ov.xml:system/etc/permissions/privapp-permissions-google-ov.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-ow.xml:system/etc/permissions/privapp-permissions-google-ow.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-oz.xml:system/etc/permissions/privapp-permissions-google-oz.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-rc.xml:system/etc/permissions/privapp-permissions-google-rc.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-rs.xml:system/etc/permissions/privapp-permissions-google-rs.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-rv.xml:system/etc/permissions/privapp-permissions-google-rv.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-rx.xml:system/etc/permissions/privapp-permissions-google-rx.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-sc.xml:system/etc/permissions/privapp-permissions-google-sc.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-sm.xml:system/etc/permissions/privapp-permissions-google-sm.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-sn.xml:system/etc/permissions/privapp-permissions-google-sn.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-so.xml:system/etc/permissions/privapp-permissions-google-so.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-sv.xml:system/etc/permissions/privapp-permissions-google-sv.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-sw.xml:system/etc/permissions/privapp-permissions-google-sw.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-sz.xml:system/etc/permissions/privapp-permissions-google-sz.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-uc.xml:system/etc/permissions/privapp-permissions-google-uc.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-uv.xml:system/etc/permissions/privapp-permissions-google-uv.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-vc.xml:system/etc/permissions/privapp-permissions-google-vc.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-ve.xml:system/etc/permissions/privapp-permissions-google-ve.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-vm.xml:system/etc/permissions/privapp-permissions-google-vm.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-vn.xml:system/etc/permissions/privapp-permissions-google-vn.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google-wc.xml:system/etc/permissions/privapp-permissions-google-wc.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/privapp-permissions-google.xml:system/etc/permissions/privapp-permissions-google.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/split-permissions-google.xml:system/etc/permissions/split-permissions-google.xml \
    vendor/gapps/arm64/proprietary/etc/permissions/variants-permissions-google.xml:system/etc/permissions/variants-permissions-google.xml \
    vendor/gapps/arm64/proprietary/etc/preferred-apps/google.xml:system/etc/preferred-apps/google.xml \
    vendor/gapps/arm64/proprietary/etc/security/fsverity/gms_fsverity_cert.der:system/etc/security/fsverity/gms_fsverity_cert.der \
    vendor/gapps/arm64/proprietary/etc/security/fsverity/play_store_fsi_cert.der:system/etc/security/fsverity/play_store_fsi_cert.der \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google-hiddenapi-package-whitelist.xml:system/etc/sysconfig/google-hiddenapi-package-whitelist.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google-initial-package-stopped-states.xml:system/etc/sysconfig/google-initial-package-stopped-states.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google-install-constraints-allowlist.xml:system/etc/sysconfig/google-install-constraints-allowlist.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google-rollback-package-whitelist.xml:system/etc/sysconfig/google-rollback-package-whitelist.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google-staged-installer-whitelist.xml:system/etc/sysconfig/google-staged-installer-whitelist.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google.xml:system/etc/sysconfig/google.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google_build.xml:system/etc/sysconfig/google_build.xml \
    vendor/gapps/arm64/proprietary/etc/sysconfig/google_exclusives_enable.xml:system/etc/sysconfig/google_exclusives_enable.xml \
    vendor/gapps/arm64/proprietary/framework/com.google.android.dialer.support.jar:system/framework/com.google.android.dialer.support.jar \
    vendor/gapps/arm64/proprietary/framework/com.google.android.maps.jar:system/framework/com.google.android.maps.jar
