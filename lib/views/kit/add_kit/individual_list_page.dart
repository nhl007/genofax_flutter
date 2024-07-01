import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/individual_item_widget.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../controller/kit_controller.dart';
import '../../../widgets/input_field.dart';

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
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Add Member",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: MyTheme.backArrowSize,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginRegular,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              Text(
                "Family Members",
                style: textStyleSubHeading.copyWith(
                  color: MyTheme.colorMenuBackground,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: Center(
                  child: MaterialButton(
                    onPressed: () {
                      showAddIndividualDialog(
                        individual: null,
                      );
                    },
                    color: MyTheme.colorMenuBackground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        MyTheme.cornerRadiusRegular,
                      ),
                    ),
                    minWidth: 150,
                    height: 40,
                    child: Text(
                      "Add Member",
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: MyTheme.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              Container(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.58,
                ),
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
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            itemCount: controller.individualList.length,
                            itemBuilder: (context, index) {
                              return IndividualItemWidget(
                                individual: controller.individualList[index],
                                onClicked: () {
                                  showAddIndividualDialog(
                                    individual:
                                        controller.individualList[index],
                                  );
                                },
                              );
                            },
                          );
                  },
                ),
              ),
              ContactUsCard(onTap: () {
                _launchUrl(Uri.parse("https://genofax.com/contact-us"));
              }),
              SizedBox(
                height: MyTheme.marginRegular,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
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
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          content: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            padding: EdgeInsets.all(
              MyTheme.marginMedium,
            ),
            decoration: BoxDecoration(
              color: MyTheme.colorBackground,
              borderRadius: BorderRadius.circular(
                MyTheme.cornerRadiusRegular,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        individual == null
                            ? "Add Family Member"
                            : "Update Family Member",
                        style: textStyleRegular.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        "assets/icons/ic_close_gray.png",
                        height: 20,
                        width: 20,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                InputField(
                  title: "Name",
                  hint: "Input Name Here",
                  textEditingController: _nameController,
                  isPassword: false,
                  isEnabled: true,
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(left: 2),
                  child: Text(
                    "Relation",
                    style: textStyleSmall,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginExtraSmall,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: MyTheme.colorTagBackground,
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        MyTheme.cornerRadiusRegular,
                      ),
                    ),
                    border: Border.all(
                      color: MyTheme.colorSecondary,
                      width: 0.5,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MyTheme.marginSmall,
                      vertical: 0,
                    ),
                    child: DropdownButton(
                      icon: Icon(
                        Icons.keyboard_arrow_down_outlined,
                        size: 25,
                        color: MyTheme.colorSecondary,
                      ),
                      dropdownColor: MyTheme.colorTagBackground,
                      underline: const SizedBox(),
                      isExpanded: true,
                      value: selectedRelation,
                      hint: Text(
                        "Select Relation",
                        style: textStyleSmall,
                      ),
                      items: [
                        "Spouse",
                        "Son",
                        "Daughter",
                        "Father",
                        "Mother",
                        "Brother",
                        "Sister"
                      ].map((relation) {
                        return DropdownMenuItem(
                          value: relation,
                          child: Text(
                            relation,
                            style: textStyleSmall,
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
                  height: MyTheme.marginExtraLarge,
                ),
                MaterialButton(
                  elevation: 0,
                  hoverElevation: 0,
                  focusElevation: 0,
                  highlightElevation: 0,
                  minWidth: 100,
                  height: 40,
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      MyTheme.cornerRadiusRegular,
                    ),
                  ),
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
                            ? addFamilyMember(
                                name: _nameController.text,
                                relation: selectedRelation!)
                            : updateFamilyMember(
                                id: individual.id,
                                name: _nameController.text,
                                relation: selectedRelation!);
                      });
                    }
                  },
                  child: Text(
                    "Save",
                    style: textStyleSmall.copyWith(
                      color: MyTheme.white,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }

  void addFamilyMember({required String name, required String relation}) async {
    var response =
        await KitRepository().storeIndividual(name: name, relation: relation);
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
        _showSnackBar(
            title: "Success",
            message: "Family member profile has been added",
            isSuccess: true);
        kitController.fetchIndividualList();
      });
    } else {
      setState(() {
        _isLoading = false;
        formatErrorMessageAndShow(response.body);
      });
    }
  }

  void updateFamilyMember(
      {required int id, required String name, required String relation}) async {
    var response = await KitRepository()
        .updateIndividual(id: id, name: name, relation: relation);
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
        _showSnackBar(
            title: "Success",
            message: "Family member profile has been updated",
            isSuccess: true);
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

  void _showSnackBar(
      {required String title,
      required String message,
      bool isSuccess = false}) {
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
