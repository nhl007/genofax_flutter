import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/individual_item_widget.dart';
import 'package:get/get.dart';

import '../../../controller/kit_controller.dart';
import '../../../utils/constants.dart';

class IndividualListPage extends StatefulWidget {
  const IndividualListPage({super.key});

  @override
  State<IndividualListPage> createState() => _IndividualListPageState();
}

class _IndividualListPageState extends State<IndividualListPage> {
  static const List<String> choices = <String>[Constants.add];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorPrimary,
        title: const Text("Family Members"),
        actions: <Widget>[
          PopupMenuButton<String>(
            onSelected: choiceAction,
            itemBuilder: (BuildContext context) {
              return choices.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GetX<KitController>(
              builder: (controller) {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: controller.individualList.length,
                  itemBuilder: (context, index) {
                    //print(shopController.productList[index].node.images.edges[0].node.originalSrc);
                    return IndividualItemWidget(
                      individual: controller.individualList[index],
                      onClicked: () {
                        showAddIndividualDialog();
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void choiceAction(String choice) {
    if (choice == Constants.add) {
      showAddIndividualDialog();
    }
  }

  Future showAddIndividualDialog() => showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            "Add Family Member",
            style: textStyleTitle,
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [],
          ),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Not Now".toUpperCase(),
                  style: textStyleExtraSmall,
                )),
            TextButton(
              onPressed: () {},
              child: Text(
                "Add".toUpperCase(),
                style: textStyleExtraSmall.copyWith(
                  color: MyTheme.colorPrimary,
                ),
              ),
            ),
          ],
        ),
      );
}
