# SPDX-License-Identifier: Apache-2.0
# Prebuilt Google apps (NikGapps Core arm64 12.1)

LOCAL_PATH := $(call my-dir)

# Google Play services
include $(CLEAR_VARS)
LOCAL_MODULE := PrebuiltGmsCoreSc
LOCAL_SRC_FILES := proprietary/priv-app/PrebuiltGmsCore/PrebuiltGmsCoreSc.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_PRIVILEGED_MODULE := true
LOCAL_DEX_PREOPT := false
LOCAL_OPTIONAL_USES_LIBRARIES := org.apache.http.legacy \
    com.android.media.remotedisplay \
    com.android.location.provider \
    org.carconnectivity.android.digitalkey.secureelement \
    org.carconnectivity.android.digitalkey.timesync \
    com.google.android.ble \
    samsung.uwb \
    androidx.window.extensions \
    androidx.window.sidecar \
    com.google.android.wearable
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)

# Android Platform Services
include $(CLEAR_VARS)
LOCAL_MODULE := AndroidPlatformServices
LOCAL_SRC_FILES := proprietary/priv-app/m_independent/AndroidPlatformServices.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_PRIVILEGED_MODULE := true
LOCAL_DEX_PREOPT := false
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)

# Google Play Store
include $(CLEAR_VARS)
LOCAL_MODULE := Phonesky
LOCAL_SRC_FILES := proprietary/priv-app/Phonesky/Phonesky.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_PRIVILEGED_MODULE := true
LOCAL_DEX_PREOPT := false
LOCAL_OPTIONAL_USES_LIBRARIES := org.apache.http.legacy \
    androidx.window.extensions \
    androidx.window.sidecar
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)

# Google Services Framework
include $(CLEAR_VARS)
LOCAL_MODULE := GoogleServicesFramework
LOCAL_SRC_FILES := proprietary/priv-app/GoogleServicesFramework/GoogleServicesFramework.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_PRIVILEGED_MODULE := true
LOCAL_DEX_PREOPT := false
LOCAL_OPTIONAL_USES_LIBRARIES := org.apache.http.legacy
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)

# Contacts sync adapter
include $(CLEAR_VARS)
LOCAL_MODULE := GoogleContactsSyncAdapter
LOCAL_SRC_FILES := proprietary/app/GoogleContactsSyncAdapter/GoogleContactsSyncAdapter.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
LOCAL_OPTIONAL_USES_LIBRARIES := org.apache.http.legacy
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)

# Calendar sync adapter
include $(CLEAR_VARS)
LOCAL_MODULE := GoogleCalendarSyncAdapter
LOCAL_SRC_FILES := proprietary/app/GoogleCalendarSyncAdapter/GoogleCalendarSyncAdapter.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)

# Static framework overlay
include $(CLEAR_VARS)
LOCAL_MODULE := GmsCoreOverlay
LOCAL_SRC_FILES := proprietary/overlay/GmsCoreOverlay.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_IS_RUNTIME_RESOURCE_OVERLAY := true
LOCAL_MODULE_PATH := $(TARGET_OUT)/overlay
LOCAL_DEX_PREOPT := false
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)
