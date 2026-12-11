# FreshLine

FreshLine is a produce logistics demo for iOS and Android. It uses local sample
data and a demo sign-in. You can try it without credentials or a backend.

## What you need

The repository includes the Natively framework and native host sources in
[`natively_sdk/`](natively_sdk/). A fresh clone also needs access to the
pre-release Natively CLI. The CLI is currently available to collaborators with
access to the Natively source checkout. It provisions the pinned Flutter Zero
runtime on first run or build.

- Install Git and [Dart 3.13 or later in the Dart 3 series](https://dart.dev/get-dart).
- For iOS, use macOS with Xcode and an installed iOS Simulator runtime. Xcode
  27.1 was used to verify this checkout. [iOS setup](https://docs.flutter.dev/platform-integration/ios/setup)
- For Android, use Android Studio or the command-line SDK tools with JDK 17 or
  later, Android SDK Platform 37, platform-tools, NDK `28.2.13676358`, and CMake
  `3.22.1`. Set `ANDROID_HOME` to your SDK directory if needed. [Android setup](https://docs.flutter.dev/platform-integration/android/setup)

## Install the Natively CLI

Get access to the Natively source checkout from the maintainer. Use the
`sourceRevision` in [`natively_sdk/provenance.json`](natively_sdk/provenance.json)
to choose the matching CLI revision. Install the CLI from that Natively checkout.

```sh
dart pub global activate --source path "$PWD/packages/natively_cli"
export PATH="${PUB_CACHE:-$HOME/.pub-cache}/bin:$PATH"
natively version
```

## Run FreshLine

Clone this repository and open its root directory. Start an iOS Simulator or
Android emulator before running the app.

```sh
natively pub get
natively devices
natively run -d <device-id>
```

Replace `<device-id>` with the ID printed by `natively devices`. On iOS, you can
open Simulator with `open -a Simulator`. On Android, start an emulator in
Android Studio’s Device Manager or connect a device with USB debugging enabled.

The first run needs network access for the pinned runtime and dependencies. Run
`natively doctor` to check the local toolchain and `natively runtime info` to
inspect the runtime. In onboarding, advance to the final slide, choose
**Continue with Email**, then **Open active workspace**.

## Build locally

These commands build a debug app without launching a device:

```sh
natively build ios --debug --simulator
natively build apk --debug
```

The iOS Simulator app is under `build/ios/iphonesimulator/`. The Android APK is
under `build/app/outputs/flutter-apk/`.

**Known Android issue.** The API 37 emulator has reproduced `-105: Native
fitting rejected` while laying out the onboarding Continue button. The APK can
build successfully while this issue blocks the demo. Use the iOS Simulator for
the full onboarding flow if you hit it.

## Files to keep in Git

Keep `natively_sdk/` alongside `lib/`, `assets/`, `ios/`, `android/`, and the
pubspec files. The project resolves the snapshot through relative paths and
compiles the native host code from it. `natively run` and `natively build`
generate the platform asset copies from `natively.assets` in `pubspec.yaml`.
Keep build output, local SDK paths, generated assets, signing credentials, and
`.DS_Store` files out of Git.
