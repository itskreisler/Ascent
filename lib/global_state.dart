import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

// This class holds the global state of the application.
//
// All properties and methods in this class are static, which means you can
// access them directly without creating an instance of the class.
// For example: `GlobalState.version`
//
// This is a simple way to share state between different parts of the app.
// For more complex apps, you might want to consider a more robust state
// management solution, but this is a good starting point for a template.
class GlobalState {
  // The version of the application.
  static const version = "2.2.1";
  // The Discord invitation link.
  static String discord = "https://discord.gg/6v6HEUaRWk";

  // A platform channel for communicating with native code.
  static const platform = MethodChannel('cafe.f403.ascent/main');
  // The current route of the application. This is a reactive variable from GetX.
  static Rx<String> currentRoute = "/home".obs;
  // The application's data directory. It is initialized in the `init` method.
  static late final Directory dataDir;
  // The path to the localization assets.
  static const String localizationAssetPath = "assets/translations";
  // A reactive variable that indicates whether a certificate exists.
  static Rx<bool> hasCert = false.obs;
  // The current locale of the application.
  static String? locale;

  // A list of supported locales for internationalization.
  static const List<Locale> supportedLocale = [
    Locale('en', 'US'),
    Locale('zh', 'CN'),
    Locale('ru', 'RU'),
  ];

  // The initialization method for the global state.
  // This method should be called once when the application starts.
  // It sets up the data directory and checks for a certificate.
  static void init() async {
    dataDir = await getApplicationDocumentsDirectory();
    hasCert.value = File("${dataDir.path}/cert.pem").existsSync();
    if (kDebugMode) {
      print("Data directory: ${dataDir.path}");
    }
  }
}
