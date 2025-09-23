import 'package:get/get.dart';

// The logic class for the ConnectPage.
//
// This class is responsible for managing the state of the ConnectPage.
class ConnectLogic extends GetxController {
  // A reactive variable to track if developer options are enabled on the device.
  Rx<bool> developerOptionEnabled = false.obs;

  // A reactive variable to store the connection link.
  Rx<String> link = "".obs;

  // A reactive variable to track if a connection is currently in progress.
  Rx<bool> inProgress = false.obs;
}
