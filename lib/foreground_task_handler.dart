import 'dart:async';
import 'dart:isolate';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';

class ForegroundTaskHandler extends TaskHandler {
  @override
  Future<void> onStart(DateTime timestamp, SendPort? sendPort) async {
    // You can listen to events from the main isolate.
    // sendPort?.send('onStart');
  }

  @override
  Future<void> onEvent(DateTime timestamp, SendPort? sendPort) async {
    // sendPort?.send('onEvent');
  }

  @override
  Future<void> onDestroy(DateTime timestamp, SendPort? sendPort) async {
    // You can send data to the main isolate.
    // sendPort?.send('onDestroy');
    await FlutterForegroundTask.clearAllData();
  }

  @override
  void onButtonPressed(String id) {
    // Called when the notification button on the Android platform is pressed.
    // print('onButtonPressed >> id: $id');
  }

  @override
  void onNotificationPressed() {
    // Called when the notification itself on the Android platform is pressed.
    // print('onNotificationPressed');
  }
}
