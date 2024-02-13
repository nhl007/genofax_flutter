import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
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
  final TextEditingController _nameController = TextEditingController();
  final kitController = Get.put(KitController());
  String? selectedRelation;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorPrimary,
        title: const Text(
          "Family Members",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            Icons.arrow_back,
            color: MyTheme.white,
          ),
        ),
        actions: <Widget>[
          GestureDetector(
            onTap: () {
              _nameController.text = "";
              selectedRelation = null;
              showAddIndividualDialog();
            },
            child: Text(
              "Add   ",
              style: textStyleLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: MyTheme.colorBackground,
      body: Column(
        children: [
          Expanded(
            child: GetX<KitController>(
              builder: (controller) {
                return _isLoading
                    ? SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: MyTheme.colorPrimary,
                            backgroundColor: Colors.white,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: controller.individualList.length,
                        itemBuilder: (context, index) {
                          //print(shopController.productList[index].node.images.edges[0].node.originalSrc);
                          return IndividualItemWidget(
                            individual: controller.individualList[index],
                            onClicked: () {
                              showAddIndividualDialog(
                                individual: controller.individualList[index],
                              );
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

  Future showAddIndividualDialog({Individual? individual}) async {
    if (individual != null) {
      _nameController.text = individual.name;
      selectedRelation = individual.relation.capitalize;
    }
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, newSetState) {
        return AlertDialog(
          title: Text(
            individual == null ? "Add Family Member" : "Update Family Member",
            style: textStyleTitle,
            textAlign: TextAlign.center,
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: MyTheme.marginSmall,
              ),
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
                      "Select Relation",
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
                        newSetState(() {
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
              onPressed: () {
                if (selectedRelation == null) {
                  _showSnackBar(title: "Error", message: "Select relation");
                } else if (_nameController.text.trim().isEmpty) {
                  _showSnackBar(title: "Error", message: "Enter name");
                } else {
                  Navigator.pop(context);
                  setState(() {
                    _isLoading = true;
                    individual == null
                        ? addFamilyMember(name: _nameController.text, relation: selectedRelation!)
                        : updateFamilyMember(
                            id: individual.id, name: _nameController.text, relation: selectedRelation!);
                  });
                }
              },
              child: Text(
                individual == null ? "Add".toUpperCase() : "Update".toUpperCase(),
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorPrimary,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  void addFamilyMember({required String name, required String relation}) async {
    var response = await KitRepository().storeIndividual(name: name, relation: relation);
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
        _showSnackBar(title: "Success", message: "Family member profile has been added", isSuccess: true);
        kitController.fetchIndividualList();
      });
    } else {
      setState(() {
        _isLoading = false;
        formatErrorMessageAndShow(response.body);
      });
    }
  }

  void updateFamilyMember({required int id, required String name, required String relation}) async {
    var response = await KitRepository().updateIndividual(id: id, name: name, relation: relation);
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
        _showSnackBar(title: "Success", message: "Family member profile has been updated", isSuccess: true);
        kitController.fetchIndividualList();
      });
    } else {
      setState(() {
        _isLoading = false;
        formatErrorMessageAndShow(response.body);
      });
    }
  }

  void formatErrorMessageAndShow(String body) {
    var responseBody = jsonDecode(body);
    var message = "";
    if (responseBody['message'] != null) {
      message = responseBody['message'].toString();
    } else {
      var errorMessage = responseBody['data'];
      try {
        var errorMap = responseBody['data'] as Map<String, dynamic>;
        errorMap.forEach((key, value) {
          if (value is Iterable) {
            for (var data in value) {
              message += "$data\n";
            }
          } else {
            message += "$value\n";
          }
        });
        message = message.substring(0, message.length - 1);
      } catch (e) {
        message = errorMessage.toString();
      }
    }
    _showSnackBar(title: "Error", message: message);
  }

  void _showSnackBar({required String title, required String message, bool isSuccess = false}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: isSuccess ? Colors.green : Colors.red,
      icon: isSuccess
          ? const Icon(
              Icons.check_box_outlined,
              color: Colors.green,
            )
          : const Icon(
              Icons.warning_amber,
              color: Colors.red,
            ),
    );
  }
}
