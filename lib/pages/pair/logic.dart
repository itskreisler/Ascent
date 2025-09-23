import 'package:get/get.dart';

// The logic class for the PairPage.
//
// This class is responsible for managing the state of the PairPage.
class PairLogic extends GetxController {
  // A reactive variable to track if developer options are enabled on the device.
  Rx<bool> developerOptionEnabled = false.obs;

  // A reactive variable to track the result of starting the foreground service.
  Rx<bool> foregroundServiceStartResult = true.obs;
}
