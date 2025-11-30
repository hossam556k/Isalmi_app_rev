import 'package:flutter/material.dart';

class HadiethView extends StatelessWidget {
  const HadiethView({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Center(child: Text('hadith', style: theme.textTheme.titleLarge));
  }
}
