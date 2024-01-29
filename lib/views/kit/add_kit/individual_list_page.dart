import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';

class IndividualListPage extends StatefulWidget {
  const IndividualListPage({super.key});

  @override
  State<IndividualListPage> createState() => _IndividualListPageState();
}

class _IndividualListPageState extends State<IndividualListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorPrimary,
        title: const Text("Family Members"),
      ),
    );
  }
}
