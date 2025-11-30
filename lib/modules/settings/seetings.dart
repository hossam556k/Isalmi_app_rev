import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Center(child: Text('Settings', style: theme.textTheme.titleLarge));
  }
}
