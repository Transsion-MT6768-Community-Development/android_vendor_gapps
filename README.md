# android_vendor_gapps

Prebuilt Google apps for the Infinix Note 11 (`X663`) LineageOS 19.1 build,
from **NikGapps Core arm64 12.1**. The device tree enables them only when the
product is built with `WITH_GAPPS=true`; the default build stays GApps-free.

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

`Android.mk` builds the six apps as prebuilts (`PRESIGNED`); libraries, jars
and the `etc` files are installed by `arm64-vendor.mk` with
`PRODUCT_COPY_FILES`, so they land byte-for-byte.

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
  `git-lfs` installed; without it the APKs are pointer files and the build
  would install broken stubs.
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
