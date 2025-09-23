import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';

class PairPage extends StatelessWidget {
  PairPage({Key? key}) : super(key: key);

  final logic = Get.put(PairLogic());

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'This is the PairPage placeholder.\nEdit lib/pages/pair/view.dart to change this screen.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
