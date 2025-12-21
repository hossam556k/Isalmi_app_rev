import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiii/modules/hadieth/hadirh_details_view.dart';

class HadithView extends StatefulWidget {
  const HadithView({super.key});

  @override
  State<HadithView> createState() => _HadithViewState();
}

class _HadithViewState extends State<HadithView> {
  List<Hadithdata> hadithDataList = [];

  @override
  void initState() {
    super.initState();
    loadHadithData();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Column(
      children: [
        Image.asset("assets/images/hadith_header.png", scale: 4),
        const Divider(),
        Text("الأحاديث", style: theme.textTheme.bodyMedium),
        const Divider(),

        // لو لسه بيحمل
        if (hadithDataList.isEmpty) const CircularProgressIndicator(),

        // عرض الأحاديث
        if (hadithDataList.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: hadithDataList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      HadirhDetailsView.routeName,
                      arguments: hadithDataList[index],
                    );
                  },
                  child: ListTile(
                    title: Text(
                      hadithDataList[index].title,
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Future<void> loadHadithData() async {
    String content = await rootBundle.loadString("assets/files/ahadeth.txt");
    List<String> allHadithDataList = content.split("#");

    List<Hadithdata> loadedHadith = [];

    for (int i = 0; i < allHadithDataList.length; i++) {
      String singleHadithData = allHadithDataList[i].trim();
      if (singleHadithData.isEmpty) continue;

      int indexLength = singleHadithData.indexOf("\n");
      if (indexLength == -1) continue;

      String title = singleHadithData.substring(0, indexLength).trim();
      String body = singleHadithData.substring(indexLength + 1).trim();

      loadedHadith.add(Hadithdata(title: title, bodyContent: body));
    }

    setState(() {
      hadithDataList = loadedHadith;
    });
  }
}

class Hadithdata {
  final String title;
  final String bodyContent;

  Hadithdata({required this.title, required this.bodyContent});
}
