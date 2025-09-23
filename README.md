# Flutter Project Template

This is a template for a Flutter project that includes:

-   **State Management**: Using GetX for reactive state management.
-   **Routing**: Using GetX for route management.
-   **Internationalization**: Using the `easy_localization` package.
-   **Rust Integration**: Using `flutter_rust_bridge` to integrate Rust code.
-   **Organized Structure**: A pre-defined folder structure for models, constants, and interfaces.

## Getting Started

1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Run the App**:
    ```bash
    flutter run
    ```

## Project Structure

The project is organized as follows:

-   `lib/`: The main Dart code for the Flutter application.
    -   `core/`: Shared components of the application.
        -   `models/`: Data model classes.
        -   `constants/`: Constant values.
        -   `interfaces/`: Abstract classes or interfaces.
    -   `pages/`: The different pages (screens) of the application. Each page has a `logic.dart` and a `view.dart`.
    -   `native/`: Code related to the Rust bridge.
    -   `global_state.dart`: Manages the application's global state.
    -   `main.dart`: The entry point of the application and where the routes are defined.
-   `rust/`: The Rust code that is integrated with the Flutter app.
-   `assets/translations/`: JSON files for internationalization (i18n).

## How to Create a New Page

To create a new page, follow these steps:

1.  **Create Page Files**:
    -   Create a new directory in `lib/pages/` for your page (e.g., `lib/pages/my_page/`).
    -   Inside this directory, create two files:
        -   `view.dart`: This will contain the UI for your page. It should be a `StatelessWidget` or `StatefulWidget`.
        -   `logic.dart`: This will contain the business logic for your page. It should extend `GetxController`.

2.  **Define the Logic**:
    -   In `logic.dart`, create a class that extends `GetxController`.
    -   Add any reactive variables or methods that your page needs.

    ```dart
    // lib/pages/my_page/logic.dart
    import 'package:get/get.dart';

    class MyPageLogic extends GetxController {
      Rx<int> counter = 0.obs;

      void increment() {
        counter.value++;
      }
    }
    ```

3.  **Create the View**:
    -   In `view.dart`, create a `StatelessWidget` and use `Get.put()` to create an instance of your logic class.
    -   Use `Obx()` to wrap any widgets that should rebuild when a reactive variable changes.

    ```dart
    // lib/pages/my_page/view.dart
    import 'package:flutter/material.dart';
    import 'package:get/get.dart';

    import 'logic.dart';

    class MyPage extends StatelessWidget {
      MyPage({Key? key}) : super(key: key);

      final logic = Get.put(MyPageLogic());

      @override
      Widget build(BuildContext context) {
        return const Center(
          child: Text('My Page'),
        );
      }
    }
    ```

4.  **Add the Route**:
    -   Open `lib/main.dart` and add a new `GetPage` to the `getPages` list in the `GetMaterialApp`.
    -   Import your new page's view file.
    -   Wrap your page's view in a `Scaffold` with the `BottomNavigationBarComponent`.

    ```dart
    // lib/main.dart
    // ...
    import 'package:your_app/pages/my_page/view.dart'; // Import your new page

    class AscentApp extends StatelessWidget {
      // ...
      @override
      Widget build(BuildContext context) {
        return GetMaterialApp(
          // ...
          getPages: [
            // ...
            GetPage(
              name: '/my_page',
              page: () => Scaffold(
                body: MyPage(),
                bottomNavigationBar: const BottomNavigationBarComponent(),
              ),
            ),
          ],
        );
      }
    }
    ```

5.  **Navigate to the Page**:
    -   You can now navigate to your new page using the bottom navigation bar or programmatically with `Get.toNamed('/my_page')`.

## Useful Commands

-   **Get dependencies**:
    ```bash
    flutter pub get
    ```
-   **Analyze the code**:
    ```bash
    flutter analyze
    ```
-   **Format the code**:
    ```bash
    flutter format .
    ```
-   **Build the app**:
    ```bash
    flutter build apk --split-per-abi
    ```

## Build

1.  Make sure you have Flutter and Rust installed.
2.  Run `flutter build apk`. The build process should automatically configure everything.
