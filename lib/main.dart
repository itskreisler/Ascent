import 'package:ascent/routes.dart';
import 'package:ascent/theme_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'components/bottom_navigation_bar/view.dart';
import 'global_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  Get.put(ThemeController());

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('es', 'ES')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      child: const AscentApp(),
    ),
  );
}

class AscentApp extends StatelessWidget {
  const AscentApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(
      () => GetMaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode:
            themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        initialRoute: Routes.defaultRoute,
        getPages: [
          GetPage(
            name: Routes.defaultRoute,
            page: () => Scaffold(
              body: Navigator(
                key: Get.nestedKey(1),
                initialRoute: Routes.defaultRoute,
                onGenerateRoute: (settings) {
                  final page = Routes.routes
                      .firstWhere((page) => page.name == settings.name);
                  return GetPageRoute(
                    page: page.page,
                    settings: settings,
                    transition: page.transition,
                  );
                },
              ),
              bottomNavigationBar: BottomNavigationBarComponent(),
            ),
          ),
        ],
        routingCallback: (routing) {
          GlobalState.currentRoute.value = routing!.current;
        },
      ),
    );
  }
}