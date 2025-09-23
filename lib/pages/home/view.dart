import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final logic = Get.put(HomeLogic());

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'This is the HomePage placeholder.\nEdit lib/pages/home/view.dart to change this screen.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
