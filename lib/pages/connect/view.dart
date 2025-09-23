import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';

class ConnectPage extends StatelessWidget {
  ConnectPage({Key? key}) : super(key: key);

  final logic = Get.put(ConnectLogic());

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'This is the ConnectPage placeholder.\nEdit lib/pages/connect/view.dart to change this screen.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
