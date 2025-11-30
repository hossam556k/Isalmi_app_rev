import 'package:flutter/material.dart';

class QuranView extends StatefulWidget {
  const QuranView({super.key});

  @override
  State<QuranView> createState() => _QuranViewState();
}

class _QuranViewState extends State<QuranView> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Center(child: Text('quran', style: theme.textTheme.titleLarge));
  }
}
