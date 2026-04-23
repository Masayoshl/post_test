import 'package:flutter/material.dart';
import 'package:post_test/app/di/injector.dart';
import 'package:post_test/app/router/router.dart';
import 'package:post_test/app/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppInjector(
      child: MaterialApp.router(
        theme: ThemeDataValues.theme,
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
