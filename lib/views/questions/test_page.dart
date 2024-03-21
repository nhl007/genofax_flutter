import 'package:flutter/material.dart';

class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  List<String> items = ['Yes', 'No', 'Maybe'];
  int selectedItemIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Multiple Selection List'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
            onTap: () {
              setState(() {
                if (items[index] == 'No') {
                  // If "No" option is selected, uncheck all selections and disable other items
                  selectedItemIndex = selectedItemIndex == index ? -1 : index;
                } else {
                  // If any other option is selected, toggle its selection
                  selectedItemIndex = selectedItemIndex == index ? -1 : index;
                  // If "No" was previously selected, enable other items
                  selectedItemIndex = selectedItemIndex == -1 ? index : selectedItemIndex;
                }
              });
            },
            selected: selectedItemIndex == index,
            enabled: items[index] != 'No' || selectedItemIndex == index,
            // Disable other items when "No" option is selected or enable them when not selected
          );
        },
      ),
    );
  }
}
