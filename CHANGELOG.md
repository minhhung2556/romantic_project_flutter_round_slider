## [2.0.0] - 09/12/2026

* **Breaking Changes**:
  * Requires Flutter 3.47.0 or newer and Dart 3.13.0 or newer.
  * Migrated from `package:flutter/material.dart` to the standalone [`material_ui`](https://pub.dev/packages/material_ui) package, following the [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Apps must depend on `material_ui` (it is pulled in transitively).
  * `RoundSlider.onChanged` is now typed as `ValueChanged<double>` instead of `Function(double)`.
* **Improvements**:
  * Verified with Flutter 3.50.1 (Dart 3.14.0).
  * `flutter analyze` reports no issues.
  * `RoundSliderStyle` now compares and hashes `lineLengths`, `glowColorStops` and `glowStops` by content.
  * Uses `Color.withValues` instead of the deprecated `withOpacity`.
* **Tests**:
  * Added widget tests for `RoundSlider` (rendering, drag gestures, value clamping, animation) and unit tests for the math helpers.
* **Example**:
  * Migrated to `material_ui` and simplified the example app.
  * Aligned the bundle id to `com.romanticdeveloper.example` on Android and iOS.
  * Upgraded the Android project (Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20) to build with Flutter 3.50.1.
  * Refreshed `demo.gif`.

## [1.0.0] - 01/07/2021

* First release version.
