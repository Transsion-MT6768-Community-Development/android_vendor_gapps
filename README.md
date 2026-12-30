# android_vendor_gapps

Prebuilt Google apps for the Infinix Note 11 (`X663`) crDroid Android 13
build, extracted from **BiTGApps Core arm64 13.0.0**. This branch is
`arm64-13`; the older LineageOS 19.1 / NikGapps package stays on
`arm64-12.1`.

## Source

| Item | Value |
|---|---|
| Package | `BiTGApps-arm64-13.0.0-20260822-112657-CORE.zip` |
| Size | `73,513,863` bytes |
| SHA-256 | `6f77efbd17fe43e35dfd9a271c903fee7776c3b131cf7c8ec5fd21ffcb67d4de` |
| Payload | extracted from the package `tar/*.tar.xz` archives, 56 files (about 195 MiB uncompressed) |

The package's own `installer.sh` file list and Android 13 (SDK 33) staging
rules were used as the target map; the build installs the files itself, so no
recovery installer is involved.

## Layout

`arm64/proprietary/` mirrors the runtime locations under `/system`:

| Path | Contents |
|---|---|
| `priv-app/PrebuiltGmsCore/PrebuiltGmsCore.apk` | Google Play services (`com.google.android.gms`) |
| `priv-app/ConfigUpdater/ConfigUpdater.apk` | Google ConfigUpdater |
| `priv-app/GoogleExtServices/GoogleExtServices.apk` | Google ExtServices (`com.google.android.ext.services`) |
| `priv-app/GoogleServicesFramework/GoogleServicesFramework.apk` | Google Services Framework (`com.google.android.gsf`) |
| `priv-app/Phonesky/Phonesky.apk` | Google Play Store (`com.android.vending`) |
| `app/GoogleContactsSyncAdapter/` | Contacts sync adapter |
| `app/GoogleCalendarSyncAdapter/` | Calendar sync adapter |
| `app/GoogleExtShared/GoogleExtShared.apk` | Google Ext Shared library |
| `overlay/PlayStoreOverlay.apk` | static framework overlay, priority 99 |
| `framework/` | `com.google.android.maps.jar`, `com.google.android.dialer.support.jar` |
| `etc/permissions/` | privapp/split/variant allowlists and library declarations |
| `etc/sysconfig/` | feature/config whitelists |
| `etc/preferred-apps/` | preferred app declarations |
| `etc/security/fsverity/` | GMS/Play Store fs-verity certificates |

`Android.mk` builds the eight apps and the overlay as prebuilt modules
(`PRESIGNED`); libraries, jars and the `etc` files are installed by
`arm64-vendor.mk` with `PRODUCT_COPY_FILES`, so they land byte-for-byte.

## Package contents not included

The BiTGApps Core zip also bundles `SetupWizardPrebuilt` and `GoogleRestore`
for its optional `ro.config.setupwizard=true` / `enforce` mode; the default
installer does not install them, so they are not included here. The package
removes all three `Default.tar.xz` default-permission XML files on SDK 33, so
those are not installed either.

## Build integration

Clone to `vendor/gapps` inside the crDroid Android 13 tree:

```sh
git clone -b arm64-13 https://github.com/Transsion-MT6768-Community-Development/android_vendor_gapps.git vendor/gapps
```

The device tree (`device/infinix/X663`) enables GApps by default
(`WITH_GAPPS ?= true`) and inherits `vendor/gapps/arm64/arm64-vendor.mk`.
Disable with `WITH_GAPPS=false` if needed.

Make does not remove installed files that leave `PRODUCT_PACKAGES`, so a build
with `WITH_GAPPS=false` after a GApps build keeps the apps in the system image
unless `mka installclean` runs first.

## Notes

- Files are stored with Git LFS (`*.apk`, `*.jar`, `*.so`). Clone with
  `git-lfs` installed; without it the APKs are pointer files and the build
  would install broken stubs.
- The apps are signed by Google and are **not** redistributable with public
  ROM releases. Use a GApps build for private use only; published X663 builds
  should stay GApps-free or be handled per Google's terms.
- Play Integrity / SafetyNet will fail on a test-key (`eng`/`userdebug`) build
  regardless of this package.
- GApps installed this way survive OTA updates because they are part of the
  system image; no `addon.d` script is used.
- The upstream BiTGApps project's installer is GPLv3; the bundled APKs remain
  Google's copyrighted works. This repository only repackages the payload for
  the local X663 build.

## Commit conventions

- One atomic commit per single logical change; push every commit immediately to `origin`.
- Do not add explanatory lines/comments about an error or fix to source files; keep diagnostic context in the commit message only.
- Commit message format (first line is the short commit heading):

```text
<short commit heading>

File changed: <paths>
Error: <observed error or N/A>
Why it happened: <root cause>
Fix: <change and verification>
```
