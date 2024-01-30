import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/individual_item_widget.dart';
import 'package:get/get.dart';

import '../../../controller/kit_controller.dart';
import '../../../utils/constants.dart';
import '../../../widgets/input_field_with_title.dart';

class IndividualListPage extends StatefulWidget {
  const IndividualListPage({super.key});

  @override
  State<IndividualListPage> createState() => _IndividualListPageState();
}

class _IndividualListPageState extends State<IndividualListPage> {
  static const List<String> choices = <String>[Constants.add];
  final TextEditingController _nameController = TextEditingController();
  String? selectedRelation;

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
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(
                  "Relation",
                  style: TextStyle(
                    color: MyTheme.colorTextDark,
                    fontSize: MyTheme.textSizeRegular,
                  ),
                ),
              ),
              SizedBox(
                height: MyTheme.marginSmall,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: MyTheme.colorItemBackground,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8.0),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MyTheme.marginSmall,
                    vertical: 0,
                  ),
                  child: DropdownButton(
                    value: selectedRelation,
                    underline: const SizedBox(),
                    isExpanded: true,
                    hint: Text(
                      "Spouse",
                      style: textStyleRegular.copyWith(
                        color: MyTheme.colorTextDark,
                      ),
                    ),
                    items: ["Spouse", "Son", "Daughter", "Father", "Mother", "Brother", "Sister"].map((relation) {
                      return DropdownMenuItem(
                        value: relation,
                        child: Text(
                          relation,
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorTextDark,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (relation) {
                      if (selectedRelation != relation) {
                        print(relation);
                        setState(() {
                          selectedRelation = relation!;
                        });
                      }
                    },
                  ),
                ),
              ),
              SizedBox(
                height: MyTheme.marginMedium,
              ),
              InputFieldWithTitle(
                title: "Name",
                hint: "Enter name",
                textEditingController: _nameController,
                isPassword: false,
                isEnabled: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Not Now".toUpperCase(),
                style: textStyleSmall,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "Add".toUpperCase(),
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorPrimary,
                ),
              ),
            ),
          ],
        ),
      );
}
