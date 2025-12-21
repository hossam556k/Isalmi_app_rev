import 'package:flutter/material.dart';
import 'package:islamiii/core/application_theme_manager.dart';
import 'package:islamiii/core/settings_provider.dart';
import 'package:islamiii/l10n/app_localizations.dart';
import 'package:islamiii/layout/layout_view.dart';
import 'package:islamiii/modules/hadieth/hadirh_details_view.dart';
import 'package:islamiii/modules/quran/quran_details_view.dart';
import 'package:islamiii/modules/splash_view/splash.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<SettingsProvider>(context);
    return MaterialApp(
      locale: Locale(provider.currentLanguage),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ApplicationThemeManager.lightThemeData,
      themeMode: provider.currentThemeMode,
      darkTheme: ApplicationThemeManager.darkThemeData,
      initialRoute: "/",
      routes: {
        Splash.routeName: (context) => const Splash(),
        LayoutView.routeName: (context) => const LayoutView(),
        QuranDetailsView.routeName: (context) => const QuranDetailsView(),
        HadirhDetailsView.routeName: (context) => const HadirhDetailsView(),
      },
    );
  }
}
