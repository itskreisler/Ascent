import 'package:ascent/global_state.dart';
import 'package:ascent/native/frb_generated.dart';
import 'package:ascent/routes.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Load localizations
  await EasyLocalization.ensureInitialized();

  await RustLib.init();
  // Set some final global data
  GlobalState.init();

  runApp(
    EasyLocalization(
      supportedLocales: GlobalState.supportedLocale,
      path: GlobalState.localizationAssetPath,
      fallbackLocale: GlobalState.supportedLocale[0],
      child: const AscentApp(),
    ),
  );
}

class AscentApp extends StatelessWidget {
  const AscentApp({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalState.locale = context.deviceLocale.toString();
    return GetMaterialApp(
      initialRoute: Routes.defaultRoute,
      getPages: Routes.routes,
      defaultTransition: Transition.fade,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}