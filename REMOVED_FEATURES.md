# Removed Features

This file documents the features that were removed from the original project to make this a more general-purpose template. You can use this guide to re-integrate these features if you need them.

## `bruno` UI Library

The `bruno` UI library was used for some UI components, including the original bottom navigation bar. It was removed to make the template less opinionated.

**To add it back:**

1.  Add the dependency to your `pubspec.yaml`:
    ```yaml
    dependencies:
      bruno: ^3.4.3
    ```

2.  Run `flutter pub get`.

3.  You can now use the `bruno` components in your app. For more information, see the [`bruno` documentation](https://pub.dev/packages/bruno).

## Foreground Task Logic

The original application used the `flutter_foreground_task` package to run tasks in the background. This was removed as it is a very specific feature.

**To add it back:**

1.  Add the dependency to your `pubspec.yaml`:
    ```yaml
    dependencies:
      flutter_foreground_task:
        git:
          url: https://github.com/4o3F/flutter_foreground_task
    ```

2.  Run `flutter pub get`.

3.  You will need to re-create the `lib/foreground/` directory and the related files. The original implementation contained logic for pairing and connecting to a device. You can use the original project as a reference for this.

## Original Rust Logic

The original Rust code contained logic for ADB pairing and connecting, and for filtering a specific URL from a log file. This was replaced with a simple "hello world" example.

**To restore it:**

1.  You will need to restore the original content of the `rust/` directory. The main files were:
    -   `rust/src/api.rs`
    -   `rust/src/connect.rs`
    -   `rust/src/pair.rs`
    -   `rust/src/lib.rs`

2.  You will also need to add back the local path dependency in your `pubspec.yaml`:
    ```yaml
    dependencies:
      rust_lib_ascent:
        path: rust_builder
    ```

## Specialized Android Plugins

The original application used several plugins for specific Android features. These were removed to make the template more general-purpose.

**To add them back:**

1.  Add the dependencies to your `pubspec.yaml`:
    ```yaml
    dependencies:
      multicast_dns: ^0.3.2+5
      android_intent_plus: ^5.2.2
      root: ^2.0.4
      receive_intent: ^0.2.4
    ```

2.  Run `flutter pub get`.

## Analytics (`mixpanel_flutter`)

The original application used Mixpanel for analytics. This was removed as the choice of analytics provider is often project-specific.

**To add it back:**

1.  Add the dependency to your `pubspec.yaml`:
    ```yaml
    dependencies:
      mixpanel_flutter: ^2.2.0
    ```

2.  Run `flutter pub get`.

3.  You will need to initialize Mixpanel in your `main.dart` or `global_state.dart` and add tracking events where needed. The original `global_state.dart` contained the following:
    ```dart
    import 'package:mixpanel_flutter/mixpanel_flutter.dart';

    class GlobalState {
      // ...
      static late Mixpanel mixpanel;

      static void init() async {
        // ...
        mixpanel = await Mixpanel.init("YOUR_MIXPANEL_TOKEN",
            trackAutomaticEvents: true);
      }
    }
    ```
