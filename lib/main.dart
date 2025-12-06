import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/theme/dark.dart';
import 'core/theme/light.dart';
import 'route.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      darkTheme: darkTheme(),
      theme: lightTheme(),
      themeMode: ThemeMode.system,
      initialRoute: '/',
      getPages: pages,
    );
  }
}
