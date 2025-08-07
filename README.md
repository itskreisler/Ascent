# Flutter Template

This is a Flutter template project that you can use as a starting point for your own applications. It includes a basic structure with four pages, a dark mode switch, a counter example, and examples of how to use some popular packages.

## Prerequisites

To build and run this application, you will need to have the following software installed:

*   **Flutter SDK:** You can find the installation instructions on the [official Flutter website](https://flutter.dev/docs/get-started/install).
*   **Android Studio:** You can download it from the [official Android Studio website](https://developer.android.com/studio). Make sure to install the Android SDK as well.

## How to build and run the app

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/your-username/your-repo.git
    ```
2.  **Install the dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the app:**
    ```bash
    flutter run
    ```

## How to create a new page

1.  **Create a new logic file:**
    Create a new file in `lib/pages` with the following content:
    ```dart
    import 'package:get/get.dart';

    class MyPageLogic extends GetxController {
    }
    ```
2.  **Create a new view file:**
    Create a new file in `lib/pages` with the following content:
    ```dart
    import 'package:flutter/material.dart';
    import 'package:get/get.dart';

    import 'logic.dart';

    class MyPage extends StatelessWidget {
      MyPage({Key? key}) : super(key: key);

      final logic = Get.put(MyPageLogic());

      @override
      Widget build(BuildContext context) {
        return const Scaffold(
          body: Center(
            child: Text('Hello My Page'),
          ),
        );
      }
    }
    ```
3.  **Add the new page to the routes:**
    Open the `lib/routes.dart` file and add a new route for your page:
    ```dart
    GetPage(name: '/my-page', page: () => MyPage()),
    ```
    You will also need to add a new entry to the `route2index` and `index2route` methods.

## How to edit an existing page

To edit an existing page, you just need to modify the corresponding view and logic files in the `lib/pages` directory. For example, to edit the home page, you would modify `lib/pages/home/view.dart` and `lib/pages/home/logic.dart`.

## How to use the included packages

### easy_localization

This package is used for internationalization. To add a new translation, you need to add a new JSON file to the `assets/translations` directory. For example, to add a French translation, you would create a `fr-FR.json` file with the following content:
```json
{
  "hello": "Bonjour"
}
```
You also need to add the new locale to the `supportedLocales` list in the `lib/main.dart` file.

To use a translated string in your code, you can use the `tr()` method:
```dart
Text('hello'.tr()),
```

### flutter_foreground_task

This package is used to run tasks in the background. You can find an example of how to use it in the `lib/pages/info/view.dart` file.

### http

This package is used to make HTTP requests. You can find an example of how to use it in the `lib/pages/info/view.dart` file.
