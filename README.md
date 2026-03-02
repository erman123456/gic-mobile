# GIC Mobile - main_app

## Getting Started

### Build Runner

`flutter pub run build_runner build --delete-conflicting-outputs`

### Translation

[Google Sheet url](https://docs.google.com/spreadsheets/d/1D6t3h3jwoMO6FdussgPBjMVtqrnH6V5i1XVZvZMygA0/edit#gid=0)

Untuk update translation:

```
cd lib/lang
dart update_localization.dart
flutter format localization.g.dart
```

### Build APK

`flutter build apk --split-per-abi --debug --flavor staging`

`flutter build apk --split-per-abi --release --flavor production`

### Build App Bundle

`flutter build appbundle --flavor production --release`

### Build iOS build archive with Xcode

`flutter build ipa --release`

### flutter run without null safety

`flutter run --no-sound-null-safety`

### update ios build number, version and other config

`flutter build ios --config-only`

### remote local branch that not on remote ([reference](https://stackoverflow.com/a/33548037/4917020))

`git fetch -p && for branch in $(git branch -vv | grep ': gone]' | awk '{print $1}'); do git branch -D $branch; done`

### test uri

`adb shell 'am start -W -a android.intent.action.VIEW -c android.intent.category.BROWSABLE -d "https://www.gicindonesia.com/gic-trade/open/main/wallet"'`
`adb shell 'am start -W -a android.intent.action.VIEW -c android.intent.category.BROWSABLE -d "gicmainapp://main-activity"'`

`/usr/bin/xcrun simctl openurl booted "https://www.gicindonesia.com/gic-trade/open/"`
`/usr/bin/xcrun simctl openurl booted "gicmainapp://main-activity"`

### get SHA-1 firebase [reference](https://stackoverflow.com/a/58767500/4917020)

`cd android`

`./gradlew signingReport` or `gradlew signingReport`

### Untuk M1 Mac, tambah ke .zshrc/.bashrc biar tinggal panggil `pod install`

`alias pod='arch -x86_64 pod'`

### Simulator untuk M1 Mac biar enggak fling pas scroll

`arch -x86_64 /Applications/Xcode.app/Contents/Developer/Applications/Simulator.app/Contents/MacOS/Simulator`

### Integration test setup

`flutter drive --driver=test_driver/integration_test_driver.dart --target=integration_test/auth_test.dart --flavor=staging`

## Noted skip refactor refreshable list
```agsl
    gic_trade, home, device_profile, profile_view
```

## Cleanup import
```bash
dart fix --dry-run
dart fix --apply --code unused_import 
```
