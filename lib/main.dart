import 'package:flutter/material.dart';
import 'package:islamiii/core/application_theme_manager.dart';
import 'package:islamiii/layout/layout_view.dart';
import 'package:islamiii/modules/splash_view/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ApplicationThemeManager.lightThemeData,
      initialRoute: "/",
      routes: {
        Splash.routeName: (context) => const Splash(),
        LayoutView.routeName: (context) => const LayoutView(),
      },
    );
  }
}
