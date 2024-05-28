import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';

class MyKitsPage extends StatefulWidget {
  const MyKitsPage({super.key});

  @override
  State<MyKitsPage> createState() => _MyKitsPageState();
}

class _MyKitsPageState extends State<MyKitsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: Center(
        child: Text("My Kits"),
      ),
    );
  }
}
