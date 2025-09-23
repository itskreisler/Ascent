import 'package:get/get.dart';

// The logic class for the HomePage.
//
// This class is responsible for managing the state of the HomePage.
// It uses the GetX package for state management.
class HomeLogic extends GetxController {
  // An example of a reactive variable.
  //
  // The `.obs` extension makes the variable observable, which means that
  // widgets that use this variable will automatically rebuild when its value changes.
  //
  // In your UI, you can wrap a widget with `Obx()` to make it reactive:
  //
  // ```dart
  // Obx(() => Text(logic.developerOptionEnabled.value.toString()))
  // ```
  //
  // You can change the value of the variable like this:
  //
  // ```dart
  // logic.developerOptionEnabled.value = true;
  // ```
  Rx<bool> developerOptionEnabled = false.obs;
}
