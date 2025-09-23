import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';

class InfoPage extends StatelessWidget {
  InfoPage({Key? key}) : super(key: key);

  final logic = Get.put(InfoLogic());

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'This is the InfoPage placeholder.\nEdit lib/pages/info/view.dart to change this screen.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
