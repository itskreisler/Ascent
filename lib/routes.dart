import 'package:ascent/pages/shell.dart';
import 'package:get/get.dart';

class Routes {
  static const String defaultRoute = "/";
  static final List<GetPage> routes = [
    GetPage(
      name: '/',
      page: () => const Shell(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ShellController>(() => ShellController());
      }),
    ),
  ];
}
