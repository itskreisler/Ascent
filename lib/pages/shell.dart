import 'package:ascent/pages/connect/view.dart';
import 'package:ascent/pages/home/view.dart';
import 'package:ascent/pages/info/view.dart';
import 'package:ascent/pages/pair/view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';

class Shell extends GetView<ShellController> {
  const Shell({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex,
          children: [
            HomePage(),
            PairPage(),
            ConnectPage(),
            InfoPage(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex,
          onTap: controller.changePage,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: tr('home.name'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.settings_bluetooth),
              label: tr('pair.name'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.wifi_tethering),
              label: tr('connect.name'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.info),
              label: tr('info.name'),
            ),
          ],
          selectedItemColor: Colors.amber[800],
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
        ),
      ),
    );
  }
}

class ShellController extends GetxController {
  final RxInt _currentIndex = 0.obs;

  int get currentIndex => _currentIndex.value;

  void changePage(int index) {
    _currentIndex.value = index;
  }
}
