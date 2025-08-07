import 'dart:convert';

import 'package:ascent/foreground_task_handler.dart';
import 'package:ascent/theme_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'logic.dart';

class InfoPage extends StatelessWidget {
  InfoPage({Key? key}) : super(key: key);

  final logic = Get.put(InfoLogic());
  final themeController = Get.put(ThemeController());

  void _initForegroundTask() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'notification_channel_id',
        channelName: 'Foreground Task Notification',
        channelDescription:
            'This notification appears when a foreground task is running.',
        channelImportance: NotificationChannelImportance.LOW,
        priority: NotificationPriority.LOW,
        iconData: const NotificationIconData(
          resType: ResourceType.mipmap,
          resPrefix: ResourcePrefix.ic,
          name: 'launcher',
        ),
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: true,
        playSound: false,
      ),
      foregroundTaskOptions: const ForegroundTaskOptions(
        interval: 5000,
        isOnceEvent: false,
        autoRunOnBoot: true,
        allowWakeLock: true,
        allowWifiLock: true,
      ),
    );
  }

  Future<void> _startForegroundTask() async {
    await FlutterForegroundTask.startService(
      notificationTitle: 'Foreground Task is running',
      notificationText: 'Tap to return to the app',
      callback: () {
        FlutterForegroundTask.setTaskHandler(ForegroundTaskHandler());
      },
    );
  }

  Future<void> _stopForegroundTask() async {
    await FlutterForegroundTask.stopService();
  }

  Future<void> _fetchData() async {
    final response = await http
        .get(Uri.parse('https://jsonplaceholder.typicode.com/todos/1'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      Get.defaultDialog(
        title: 'API Response',
        content: Text(data['title']),
      );
    } else {
      Get.defaultDialog(
        title: 'Error',
        content: const Text('Failed to fetch data'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    _initForegroundTask();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Info'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('hello'.tr()),
            const SizedBox(height: 20),
            const Text('Dark Mode'),
            Obx(
              () => Switch(
                value: themeController.isDarkMode,
                onChanged: (value) {
                  themeController.toggleTheme();
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text('Foreground Task'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _startForegroundTask,
                  child: const Text('Start'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _stopForegroundTask,
                  child: const Text('Stop'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('HTTP Request'),
            ElevatedButton(
              onPressed: _fetchData,
              child: const Text('Fetch Data'),
            ),
          ],
        ),
      ),
    );
  }
}
