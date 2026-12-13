# SPDX-License-Identifier: Apache-2.0
# GApps add-ons for X663 (arm64, Android 12.1)

PRODUCT_PACKAGES += \
    CalculatorGooglePrebuilt \
    GoogleContacts \
    GoogleTTS \
    LatinIMEGooglePrebuilt \
    LocationHistoryPrebuilt \
    MarkupGoogle \
    PrebuiltBugle \
    PrebuiltDeskClockGoogle \
    SoundPickerPrebuilt \
    CalendarGooglePrebuilt \
    CarrierServices \
    DocumentsUIGoogle \
    GoogleDialer \
    PartnerSetupPrebuilt \
    Turbo \
    WallpaperPickerGoogleRelease \
    WellbeingPreBuilt \
    DeviceHealthServicesOverlay \
    DigitalWellbeingOverlay \
    GoogleClockOverlay \
    GoogleContactsOverlay \
    GoogleDialerOverlay \
    GoogleLocationHistoryOverlay \
    GoogleMessagesOverlay \
    GoogleSoundsOverlay \
    GoogleTTSOverlay \
    GoogleWallpaperOverlay \
    TurboOverlay

# Permissions and system config
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.apps.turbo.xml:system/etc/permissions/com.google.android.apps.turbo.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.apps.wallpaper.xml:system/etc/permissions/com.google.android.apps.wallpaper.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.apps.wellbeing.xml:system/etc/permissions/com.google.android.apps.wellbeing.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.calendar.xml:system/etc/permissions/com.google.android.calendar.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.dialer.xml:system/etc/permissions/com.google.android.dialer.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.documentsui.xml:system/etc/permissions/com.google.android.documentsui.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.ims.xml:system/etc/permissions/com.google.android.ims.xml \
    vendor/gapps/arm64/addons/proprietary/etc/permissions/com.google.android.partnersetup.xml:system/etc/permissions/com.google.android.partnersetup.xml \
    vendor/gapps/arm64/addons/proprietary/etc/sysconfig/wellbeing.xml:system/etc/sysconfig/wellbeing.xml

# GBoard data
PRODUCT_COPY_FILES += \
    vendor/gapps/arm64/addons/proprietary/usr/share/ime/google/d3_lms/ko_2018030706.zip:system/usr/share/ime/google/d3_lms/ko_2018030706.zip \
    vendor/gapps/arm64/addons/proprietary/usr/share/ime/google/d3_lms/mozc.data:system/usr/share/ime/google/d3_lms/mozc.data \
    vendor/gapps/arm64/addons/proprietary/usr/share/ime/google/d3_lms/zh_CN_2018030706.zip:system/usr/share/ime/google/d3_lms/zh_CN_2018030706.zip \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/SODA_punctuation_config.pb:system/usr/srec/en-US/SODA_punctuation_config.pb \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/SODA_punctuation_model.tflite:system/usr/srec/en-US/SODA_punctuation_model.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/acousticmodel/MARBLE_DICTATION_EP.endpointer_portable_lstm_mean_stddev:system/usr/srec/en-US/acousticmodel/MARBLE_DICTATION_EP.endpointer_portable_lstm_mean_stddev \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/acousticmodel/MARBLE_DICTATION_EP.endpointer_portable_lstm_model:system/usr/srec/en-US/acousticmodel/MARBLE_DICTATION_EP.endpointer_portable_lstm_model \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/acousticmodel/MARBLE_VOICE_ACTIONS_EP.endpointer_portable_lstm_mean_stddev:system/usr/srec/en-US/acousticmodel/MARBLE_VOICE_ACTIONS_EP.endpointer_portable_lstm_mean_stddev \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/acousticmodel/MARBLE_VOICE_ACTIONS_EP.endpointer_portable_lstm_model:system/usr/srec/en-US/acousticmodel/MARBLE_VOICE_ACTIONS_EP.endpointer_portable_lstm_model \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/config.pumpkin:system/usr/srec/en-US/config.pumpkin \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/configs/ONDEVICE_MEDIUM_CONTINUOUS.config:system/usr/srec/en-US/configs/ONDEVICE_MEDIUM_CONTINUOUS.config \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/configs/ONDEVICE_MEDIUM_SHORT.config:system/usr/srec/en-US/configs/ONDEVICE_MEDIUM_SHORT.config \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/configs/ONDEVICE_MEDIUM_SHORT_compiler.config:system/usr/srec/en-US/configs/ONDEVICE_MEDIUM_SHORT_compiler.config \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/context_prebuilt/apps.txt:system/usr/srec/en-US/context_prebuilt/apps.txt \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/context_prebuilt/contacts.txt:system/usr/srec/en-US/context_prebuilt/contacts.txt \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/context_prebuilt/en-US_android-auto_car_automation.action.union_STD_FST.fst:system/usr/srec/en-US/context_prebuilt/en-US_android-auto_car_automation.action.union_STD_FST.fst \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/context_prebuilt/en-US_android-auto_manual_fixes_STD_FST.fst:system/usr/srec/en-US/context_prebuilt/en-US_android-auto_manual_fixes_STD_FST.fst \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/context_prebuilt/en-US_android-auto_top_radio_station_frequencies_STD_FST.fst:system/usr/srec/en-US/context_prebuilt/en-US_android-auto_top_radio_station_frequencies_STD_FST.fst \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/context_prebuilt/songs.txt:system/usr/srec/en-US/context_prebuilt/songs.txt \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/denorm/embedded_class_denorm.mfar:system/usr/srec/en-US/denorm/embedded_class_denorm.mfar \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/denorm/embedded_covid_19.mfar:system/usr/srec/en-US/denorm/embedded_covid_19.mfar \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/denorm/embedded_fix_ampm.mfar:system/usr/srec/en-US/denorm/embedded_fix_ampm.mfar \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/denorm/embedded_normalizer.mfar:system/usr/srec/en-US/denorm/embedded_normalizer.mfar \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/denorm/embedded_replace_annotated_punct_words_dash.mfar:system/usr/srec/en-US/denorm/embedded_replace_annotated_punct_words_dash.mfar \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/denorm/porn_normalizer_on_device.mfar:system/usr/srec/en-US/denorm/porn_normalizer_on_device.mfar \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_dictation_frontend_params.mean_stddev:system/usr/srec/en-US/endtoendmodel/marble_rnnt_dictation_frontend_params.mean_stddev \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model-encoder.part_0.tflite:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model-encoder.part_0.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model-encoder.part_1.tflite:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model-encoder.part_1.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model-rnnt.decoder.tflite:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model-rnnt.decoder.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model-rnnt.joint.tflite:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model-rnnt.joint.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model.syms.compact:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model.syms.compact \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model.word_classifier:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model.word_classifier \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_model.wpm.portable:system/usr/srec/en-US/endtoendmodel/marble_rnnt_model.wpm.portable \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/endtoendmodel/marble_rnnt_voice_actions_frontend_params.mean_stddev:system/usr/srec/en-US/endtoendmodel/marble_rnnt_voice_actions_frontend_params.mean_stddev \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/g2p:system/usr/srec/en-US/g2p \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/g2p.syms:system/usr/srec/en-US/g2p.syms \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/g2p_phonemes.syms:system/usr/srec/en-US/g2p_phonemes.syms \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/hotword.data:system/usr/srec/en-US/hotword.data \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/magic_mic/MARBLE_V2_acoustic_meanstddev_vector:system/usr/srec/en-US/magic_mic/MARBLE_V2_acoustic_meanstddev_vector \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/magic_mic/MARBLE_V2_acoustic_model.int8.tflite:system/usr/srec/en-US/magic_mic/MARBLE_V2_acoustic_model.int8.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/magic_mic/MARBLE_V2_model.int8.tflite:system/usr/srec/en-US/magic_mic/MARBLE_V2_model.int8.tflite \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/magic_mic/MARBLE_V2_vocabulary.syms:system/usr/srec/en-US/magic_mic/MARBLE_V2_vocabulary.syms \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/metadata:system/usr/srec/en-US/metadata \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/monastery_config.pumpkin:system/usr/srec/en-US/monastery_config.pumpkin \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/offline_action_data.pb:system/usr/srec/en-US/offline_action_data.pb \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/pumpkin.mmap:system/usr/srec/en-US/pumpkin.mmap \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/semantics.pumpkin:system/usr/srec/en-US/semantics.pumpkin \
    vendor/gapps/arm64/addons/proprietary/usr/srec/en-US/voice_match/MARBLE_speakerid.tflite:system/usr/srec/en-US/voice_match/MARBLE_speakerid.tflite

# GBoard properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.com.google.ime.theme_id=5 \
    ro.com.google.ime.kb_pad_port_b=8 \
    ro.com.google.ime.height_ratio=1.025 \
    ro.com.google.ime.system_lm_dir=/system/usr/share/ime/google/d3_lms
