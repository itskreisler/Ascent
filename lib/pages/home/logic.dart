import 'package:get/get.dart';

class HomeLogic extends GetxController {
  final counter = 0.obs;

  void increment() {
    counter.value++;
  }
}
