# android_vendor_henshin_os

Build configuration of HenshinOS, a community ROM based on LineageOS. It belongs at `vendor/henshin`
and leaves `vendor/lineage` unchanged.

## Add it to a LineageOS tree

`.repo/local_manifests/henshin.xml`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
  <remote name="henshin" fetch="https://github.com/Xtra-Manager-Software" />
  <remove-project name="LineageOS/android_packages_apps_Settings" />
  <project path="packages/apps/Settings" name="android_packages_apps_Settings" remote="henshin" revision="lineage-24-ios" groups="pdk-fs,pdk-cw-tvc,sysui-studio" />
  <remove-project name="LineageOS/android_packages_apps_SettingsIntelligence" />
  <project path="packages/apps/SettingsIntelligence" name="android_packages_apps_SettingsIntelligence" remote="henshin" revision="lineage-24-ios" groups="pdk-fs" />
  <remove-project name="LineageOS/android_packages_apps_SetupWizard" />
  <project path="packages/apps/SetupWizard" name="android_packages_apps_HenshinOS_SetupWizard" remote="henshin" revision="lineage-24-henshin" />
  <project path="vendor/henshin" name="android_vendor_henshin_os" remote="henshin" revision="main" />
</manifest>
```

## What it does

- **Package name**: `brunch marble` builds `HenshinOS-1.1-marble-<date>-OFFICIAL-GMS.zip`.
- **Google apps**: `WITH_GMS` is on by default. Use `export WITH_GMS=false` for a build without them,
  which is named `VANILLA`. The apps themselves are not part of this repository.
- **Official or community**: `OFFICIAL` needs an entry for the device and for the platform
  certificate of the build in `packages/apps/Settings/res/values/henshin_devices.xml`. Every other
  build is named `COMMUNITY`. Settings shows the same on the About page.
- **First setup**: `packages/apps/SetupWizard` opens the phone with the pages of HenshinOS. The
  Google setup wizard stays as it is and shows its own screens in between.

For a new version, change `HENSHIN_VERSION` in `build/tasks/henshin_package.mk` and the version in
`IosUpdateState.kt` of Settings.

Never commit signing keys here. They stay in `vendor/lineage-priv/keys`.

Assisted by LLM.
