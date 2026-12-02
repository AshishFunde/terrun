import 'package:flutter/material.dart';
import 'package:terrun/core/theme/color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.wholebackground,
      body: Center(child: Text('Home Screen', style: TextStyle(fontSize: 55))),
    );
  }
}
