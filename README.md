# android_vendor_gapps

Prebuilt Google apps for the Infinix Note 11 (`X663`) LineageOS 19.1 build,
from **NikGapps Core arm64 12.1** only. The device tree enables them only when
the product is built with `WITH_GAPPS=true`; the default build stays
GApps-free.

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
| `lib64/` | `libgdx` |
| `framework/` | `com.google.android.maps.jar`, `com.google.android.dialer.support.jar` |
| `etc/permissions/` | privapp/split allowlists and library declarations |
| `etc/sysconfig/` | features, hidden-API whitelist |
| `etc/default-permissions/` | default runtime grants |
| `etc/security/fsverity/` | GMS/Play Store fs-verity certificates |
| `etc/firmware/` | Now Playing sound models |

`Android.mk` builds the six core apps as prebuilts (`PRESIGNED`); libraries,
jars and the `etc` files are installed by `arm64-vendor.mk` with
`PRODUCT_COPY_FILES`, so they land byte-for-byte.

## Core only

The 12.1 add-ons were removed on 2026-12-13 by request. GBoard, Pixel
Wallpapers, Google TTS, Google Sounds, Carrier Services, Files by Google,
Sound Picker and their overlays are no longer included: `arm64/addons/` is
deleted and `arm64/Android.mk` defines the core modules only. The core
allowlist XML files still list some of those packages; the entries are inert
when the apps are absent.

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

- Files are stored with Git LFS (`*.apk`, `*.jar`, `*.so`). Clone with
  `git-lfs` installed;
  without it the APKs are pointer files and the build would install broken
  stubs.
- The apps are signed by Google and are **not** redistributable with public
  ROM releases. Published X663 builds stay GApps-free; a GApps build is for
  private use.
- `b1f5918` removed the 512 MiB system partition reserve, so system free space
  is measured per build instead of assumed.
- Play Integrity / SafetyNet will fail on a test-key (`eng`/`userdebug`) build
  regardless of this package.
- GApps installed this way survive OTA updates because they are part of the
  system image; no `addon.d` script is used.
- Last build with the add-ons: `eng.ubuntu.20261213.031325` (eng,
  `WITH_GAPPS=true`). It keeps 4,530,176 B free in system, 909,312 B in
  system_ext, 1,433,600 B in product and 2,924,544 B in vendor (`dumpe2fs -h`,
  0 reserved blocks). A core-only build has not been run yet.
