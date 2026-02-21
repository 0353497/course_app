import 'package:course_app/pages/welcome_page.dart';
import 'package:course_app/providers/courses_provider.dart';
import 'package:course_app/themes/dark_theme.dart';
import 'package:course_app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MainApp());
  Get.put<CoursesProvider>(CoursesProvider());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        if (Get.theme.brightness == Brightness.dark) {
          Get.changeThemeMode(ThemeMode.light);
        }
        if (Get.theme.brightness == Brightness.light) {
          Get.changeThemeMode(ThemeMode.dark);
        }
      },
      child: GetMaterialApp(
        theme: lightTheme,
        themeMode: ThemeMode.system,
        darkTheme: darkTheme,
        home: WelcomePage(),
      ),
    );
  }
}
