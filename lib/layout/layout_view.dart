import 'package:flutter/material.dart';
import 'package:islamiii/modules/hadieth/hadieth_view.dart';
import 'package:islamiii/modules/quran/quran_view.dart';
import 'package:islamiii/modules/radio/radio_view.dart';
import 'package:islamiii/modules/sebha/sebha_view.dart';
import 'package:islamiii/modules/settings/seetings.dart';

class LayoutView extends StatefulWidget {
  static const String routeName = "layout";

  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  List<Widget> screensList = [
    QuranView(),
    HadiethView(),
    SebhaView(),
    RadioView(),
    Settings(),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/bg3.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text("اسلامي"), centerTitle: true),
        body: screensList[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (value) {
            selectedIndex = value;
            setState(() {});
          },
          backgroundColor: Color(0xFFbd955e),

          items: [
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_quran@3x.png")),
              label: "Quran",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_hadeth@3x.png")),
              label: "Hadeth",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_sebha@3x.png")),
              label: "Sebha",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icon/icon_radio@3x.png")),
              label: "Radio",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}
