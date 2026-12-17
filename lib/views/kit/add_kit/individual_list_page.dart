import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/individual_item_widget.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../controller/kit_controller.dart';
import '../../../theme/text_theme.dart';
import '../../../widgets/input_field.dart';
import '../../others/contact_us_page.dart';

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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Add Member",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              Text(
                "Family Members",
                style: theme.textTheme.headlineLarge,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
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
                    color: theme.colorScheme.colorPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Dimens.cornerRadiusRegular,
                      ),
                    ),
                    minWidth: 150,
                    height: 40,
                    child: Text(
                      "Add Member",
                      style: CommonTextStyle.titleSmall.copyWith(
                        color: theme.colorScheme.colorTextInverse,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: Dimens.marginRegular,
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
                                strokeWidth: 3,
                                color: theme.colorScheme.colorTextInverse,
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
                                    individual: controller.individualList[index],
                                  );
                                },
                              );
                            },
                          );
                  },
                ),
              ),
              ContactUsCard(
                onTap: () {
                  Get.to(() => const ContactUsPage());
                },
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future showAddIndividualDialog({Individual? individual}) async {
    final theme = Theme.of(context);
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
            padding: const EdgeInsets.all(
              Dimens.marginMedium,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.colorTextInverse,
              borderRadius: BorderRadius.circular(
                Dimens.cornerRadiusRegular,
              ),
              border: Border.all(
                color: theme.colorScheme.colorHighlight,
                width: 0.5,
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
                        individual == null ? "Add Family Member" : "Update Family Member",
                        style: CommonTextStyle.titleMedium.copyWith(
                          color: theme.colorScheme.colorPrimary,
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
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                InputField(
                  title: "Name",
                  hint: "Input Name Here",
                  textEditingController: _nameController,
                  isPassword: false,
                  isEnabled: true,
                  borderColor: theme.colorScheme.colorHighlight,
                ),
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(left: 2),
                  child: Text(
                    "Relation",
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                const SizedBox(
                  height: Dimens.marginExtraSmall,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.colorBackgroundSecondary,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(
                        Dimens.cornerRadiusRegular,
                      ),
                    ),
                    border: Border.all(
                      color: theme.colorScheme.colorHighlight,
                      width: 0.5,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimens.marginSmall,
                      vertical: 0,
                    ),
                    child: DropdownButton(
                      icon: Icon(
                        Icons.keyboard_arrow_down_outlined,
                        size: 25,
                        color: theme.colorScheme.colorPrimary,
                      ),
                      dropdownColor: theme.colorScheme.colorBackgroundSecondary,
                      underline: const SizedBox(),
                      isExpanded: true,
                      value: selectedRelation,
                      hint: Text(
                        "Select Relation",
                        style: CommonTextStyle.bodyMedium.copyWith(
                          color: theme.colorScheme.colorTextDisabled,
                        ),
                      ),
                      items: ["Spouse", "Son", "Daughter", "Father", "Mother", "Brother", "Sister"].map((relation) {
                        return DropdownMenuItem(
                          value: relation,
                          child: Text(
                            relation,
                            style: CommonTextStyle.bodyMedium.copyWith(
                              color: theme.colorScheme.colorPrimary,
                              fontWeight: relation == selectedRelation
                                  ? FontWeight.w700
                                  : FontWeight.w400,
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
                const SizedBox(
                  height: Dimens.marginExtraLarge,
                ),
                MaterialButton(
                  elevation: 0,
                  hoverElevation: 0,
                  focusElevation: 0,
                  highlightElevation: 0,
                  minWidth: 100,
                  height: 40,
                  color: theme.colorScheme.colorPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      Dimens.cornerRadiusRegular,
                    ),
                  ),
                  onPressed: () {
                    if (selectedRelation == null) {
                      context.showSnackBar(title: "Error", message: "Select relation");
                    } else if (_nameController.text.trim().isEmpty) {
                      context.showSnackBar(title: "Error", message: "Enter name");
                    } else {
                      Navigator.pop(context);
                      setState(() {
                        _isLoading = true;
                        individual == null
                            ? addFamilyMember(name: _nameController.text, relation: selectedRelation!)
                            : updateFamilyMember(id: individual.id, name: _nameController.text, relation: selectedRelation!);
                      });
                    }
                  },
                  child: Text(
                    "Save",
                    style: CommonTextStyle.bodyMedium.copyWith(
                      color: theme.colorScheme.colorTextInverse,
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
    final http.Response response;
    try {
      response = await KitRepository().storeIndividual(name: name, relation: relation);
    } catch (error) {
      if (mounted) {
        setState(() => _isLoading = false);
        context.showError(error);
      }
      return;
    }
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
        context.showSnackBar(title: "Success", message: "Family member profile has been added", isSuccess: true);
        kitController.fetchIndividualList();
      });
    } else {
      setState(() {
        _isLoading = false;
      });
      context.showSnackBar(title: "Error", message: response.getErrorMessage());
    }
  }

  void updateFamilyMember({required int id, required String name, required String relation}) async {
    final http.Response response;
    try {
      response = await KitRepository().updateIndividual(id: id, name: name, relation: relation);
    } catch (error) {
      if (mounted) {
        setState(() => _isLoading = false);
        context.showError(error);
      }
      return;
    }
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
        context.showSnackBar(title: "Success", message: "Family member profile has been updated", isSuccess: true);
        kitController.fetchIndividualList();
      });
    } else {
      setState(() {
        _isLoading = false;
      });
      context.showSnackBar(title: "Error", message: response.getErrorMessage());
    }
  }
}
