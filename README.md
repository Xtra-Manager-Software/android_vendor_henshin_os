# android_vendor_henshin_os

Build configuration of HenshinOS, a community ROM based on LineageOS. It belongs at `vendor/henshin`
and leaves `vendor/lineage` unchanged.

## Add it to a LineageOS tree

`.repo/local_manifests/henshin.xml`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
  <project path="vendor/henshin" name="Xtra-Manager-Software/android_vendor_henshin_os" remote="github" revision="main" />
</manifest>
```

## What it does

- **Package name**: `brunch marble` builds `HenshinOS-1.1-marble-<date>-OFFICIAL-GMS.zip`.
- **Google apps**: `WITH_GMS` is on by default. Use `export WITH_GMS=false` for a build without them,
  which is named `VANILLA`. The apps themselves are not part of this repository.
- **Official or community**: `OFFICIAL` needs an entry for the device and for the platform
  certificate of the build in `packages/apps/Settings/res/values/henshin_devices.xml`. Every other
  build is named `COMMUNITY`. Settings shows the same on the About page.

For a new version, change `HENSHIN_VERSION` in `build/tasks/henshin_package.mk` and the version in
`IosUpdateState.kt` of Settings.

Never commit signing keys here. They stay in `vendor/lineage-priv/keys`.

Assisted by LLM.
