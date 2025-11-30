import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamiii/layout/layout_view.dart';

class Splash extends StatefulWidget {
  static const String routeName = "/";

  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, LayoutView.routeName);
    });

    // TODO: implement initState
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset("assets/images/Group 8@3x.png", fit: BoxFit.cover);
  }
}
