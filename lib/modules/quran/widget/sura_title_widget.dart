import 'package:flutter/material.dart';
import 'package:islamiii/modules/quran/quran_view.dart';

class SuraTitleWidget extends StatelessWidget {
  SuraTitleWidget({super.key, required this.data});

  final SuraData data;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            data.suraNumber,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 35, child: VerticalDivider()),
        Expanded(
          child: Text(
            data.suraName,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
