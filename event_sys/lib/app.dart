import 'package:event_sys/navigation_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'features/personalization/controllers/dynamic_ui/theme_mode_controller.dart';
import 'utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ETheme.lightTheme,
      darkTheme: ETheme.darkTheme,
      home: ENavigationMenu(),
      builder: (context, child) {
        return Obx(() => Theme(
          data: themeController.isDarkMode.value ? ETheme.darkTheme : ETheme.lightTheme,
          child: child!,
        ));
      },
    );
  }
}


