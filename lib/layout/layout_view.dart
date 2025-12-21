import 'package:flutter/material.dart';
import 'package:islamiii/l10n/app_localizations.dart';
import 'package:islamiii/modules/hadieth/hadith_view.dart';
import 'package:islamiii/modules/quran/quran_view.dart';
import 'package:islamiii/modules/radio/radio_view.dart';
import 'package:islamiii/modules/sebha/sebha_view.dart';
import 'package:islamiii/modules/settings/seetings.dart';
import 'package:provider/provider.dart';

import '../core/settings_provider.dart';

class LayoutView extends StatefulWidget {
  static const String routeName = "layout";

  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  List<Widget> screensList = [
    QuranView(),
    const HadithView(),
    const SebhaView(),
    const RadioView(),
    const Settings(),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<SettingsProvider>(context);

    var lang = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(provider.getHomeBackground()),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text(lang.islami), centerTitle: true),
        body: screensList[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (value) {
            selectedIndex = value;
            setState(() {});
          },

          items: [
            BottomNavigationBarItem(
              icon: const ImageIcon(
                AssetImage("assets/icon/icon_quran@3x.png"),
              ),
              label: lang.quran,
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_hadeth@3x.png")),
              label: lang.hadith,
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_sebha@3x.png")),
              label: lang.tasbeh,
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_radio@3x.png")),
              label: lang.radio,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: lang.settings,
            ),
          ],
        ),
      ),
    );
  }
}
