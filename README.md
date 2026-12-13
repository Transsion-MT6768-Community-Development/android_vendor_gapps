# android_vendor_gapps

Prebuilt Google apps for the Infinix Note 11 (`X663`) LineageOS 19.1 build,
from **NikGapps Core arm64 12.1** and its **12.1 add-ons**. The device tree
enables them only when the product is built with `WITH_GAPPS=true`; the default
build stays GApps-free.

## Source

| Item | Value |
|---|---|
| Package | `NikGapps-core-arm64-12.1-20260204-signed.zip` |
| URL | https://sourceforge.net/projects/nikgapps/files/Releases/Android-12.1/04-Feb-2026/NikGapps-core-arm64-12.1-20260204-signed.zip |
| Size | 90,666,948 bytes |
| SHA-256 | `cae3c6436cdc84672888408978323c8e3930852a968a7699538580a46de4380e` |
| Payload | extracted from `AppSet/Core/*.zip`, 32 files, 199,486,642 bytes |

The package's own `installer.sh` file lists were used as the target map; the
build installs the files itself, so no recovery installer is involved.

## Layout

`arm64/proprietary/` mirrors the runtime locations under `/system`:

| Path | Contents |
|---|---|
| `priv-app/PrebuiltGmsCore/PrebuiltGmsCoreSc.apk` | Google Play services (`com.google.android.gms`) |
| `priv-app/m_independent/AndroidPlatformServices.apk` | `com.google.android.gms.policy_sidecar_aps` |
| `priv-app/Phonesky/Phonesky.apk` | Google Play Store (`com.android.vending`) |
| `priv-app/GoogleServicesFramework/GoogleServicesFramework.apk` | `com.google.android.gsf` |
| `app/GoogleContactsSyncAdapter/` | Contacts sync adapter |
| `app/GoogleCalendarSyncAdapter/` | Calendar sync adapter |
| `overlay/GmsCoreOverlay.apk` | static framework overlay, priority 99 |
| `lib/`, `lib64/` | `libjni_latinimegoogle`, `libgdx` |
| `framework/` | `com.google.android.maps.jar`, `com.google.android.dialer.support.jar` |
| `etc/permissions/` | privapp/split allowlists and library declarations |
| `etc/sysconfig/` | features, hidden-API whitelist |
| `etc/default-permissions/` | default runtime grants |
| `etc/security/fsverity/` | GMS/Play Store fs-verity certificates |
| `etc/firmware/` | Now Playing sound models |

`Android.mk` builds the six core apps as prebuilts (`PRESIGNED`); libraries,
jars and the `etc` files are installed by `arm64-vendor.mk` with
`PRODUCT_COPY_FILES`, so they land byte-for-byte.

## Add-ons

`arm64/addons/proprietary/` holds 17 apps from the 04-Feb-2026 12.1 add-on
releases, 493,510,031 bytes in total. Each add-on's own `installer.sh` file
list was used as the map; `arm64/addons/Android.mk` builds the APKs and
`addons.mk` installs the rest.

| Add-on | Package | Install |
|---|---|---|
| Google Dialer | `com.google.android.dialer` | `priv-app`, overlay |
| Google Contacts | `com.google.android.contacts` | `app`, overlay |
| Google Messages | `com.google.android.apps.messaging` | `app`, overlay |
| Carrier Services | `com.google.android.ims` | `priv-app` |
| Google Calendar | `com.google.android.calendar` | `priv-app` |
| Google Clock | `com.google.android.deskclock` | `app`, overlay |
| Google Calculator | `com.google.android.calculator` | `app` |
| Files by Google | `com.google.android.documentsui` | `priv-app` |
| Gboard | `com.google.android.inputmethod.latin` | `app`, `/system/usr` data |
| Google TTS | `com.google.android.tts` | `app`, overlay |
| Google Sounds | `com.google.android.soundpicker` | `app`, overlay |
| Digital Wellbeing | `com.google.android.apps.wellbeing` | `priv-app`, sysconfig, overlay |
| Device Health Services | `com.google.android.apps.turbo` | `priv-app`, two overlays |
| Google Partner Setup | `com.google.android.partnersetup` | `priv-app` |
| Pixel Wallpapers | `com.google.android.apps.wallpaper` | `priv-app`, overlay |
| Markup | `com.google.android.markup` | `app` |
| Location History | `com.google.android.gms.location.history` | `app`, overlay |

The 11 overlays are built as `LOCAL_IS_RUNTIME_RESOURCE_OVERLAY` prebuilts and
installed in `/system/overlay`. Every privileged app's allowlist XML ships with
its add-on; the core `NikGapps-privapp-permissions-google*.xml` files also list
these packages.

Deliberately **not** preinstalled: Google Search/Assistant (its add-on installs
`Assistant.apk`, which expects the Google app), Keep (split APK), and the
content apps Chrome, YouTube, Maps, Photos, Gmail, Drive, Docs, Sheets, Slides,
Meet, Play Games, Android Auto and Books. They install normally from the Play
Store.

## Build integration

Clone to `vendor/gapps` inside the LineageOS tree:

```sh
git clone -b arm64-12.1 https://github.com/Transsion-MT6768-Community-Development/android_vendor_gapps.git vendor/gapps
```

Then either build normally (no GApps) or with the switch:

```sh
mka WITH_GAPPS=true bacon
```

On the build VM the wrapper takes the same flag without dropping the build
identity reset or the dashboard stream:

```sh
env WITH_GAPPS=true JOBS=8 ./run-build.sh eng
```

The device tree inherits `vendor/gapps/arm64/arm64-vendor.mk` only when
`WITH_GAPPS=true`.

Make does not remove installed files that leave `PRODUCT_PACKAGES`, so a build
with `WITH_GAPPS=false` after a GApps build keeps the apps in the system image
unless `mka installclean` runs first. `start-build.sh` checks for
`out/target/product/*/system/priv-app/PrebuiltGmsCoreSc` and runs
`installclean` automatically in that case; a manual `mka` build must do it by
hand.

## Notes

- Files are stored with Git LFS (`*.apk`, `*.jar`, `*.so`, and everything
  under `arm64/addons/proprietary/usr/`). Clone with `git-lfs` installed;
  without it the APKs are pointer files and the build would install broken
  stubs.
- The apps are signed by Google and are **not** redistributable with public
  ROM releases. Published X663 builds stay GApps-free; a GApps build is for
  private use.
- The payload needs ~190 MiB inside `/system`. The X663 system partition is
  padded with 512 MiB of reserved free space, so no partition resize is
  needed.
- Play Integrity / SafetyNet will fail on a test-key (`eng`/`userdebug`) build
  regardless of this package.
- GApps installed this way survive OTA updates because they are part of the
  system image; no `addon.d` script is used.
- Verified build: `eng.ubuntu.20261212.190555` (eng, `WITH_GAPPS=true`), 12:35.
  The system image keeps 533,266,432 B free (130,192 blocks); the OTA zip is
  1,148,556,203 B, SHA-256
  `d3749f5d4cd24041c6d5651abe63c75842e2f09b46aac4b507b79abdd120931d`.
