import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/views/kit/add_kit/individual_list_page.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../widgets/input_field.dart';
import '../../others/contact_us_page.dart';

class AddKitPage extends StatefulWidget {
  bool isScanning;

  AddKitPage({Key? key, this.isScanning = false}) : super(key: key);

  @override
  State<AddKitPage> createState() => _AddKitPageState();
}

class _AddKitPageState extends State<AddKitPage> {
  final authController = Get.put(AuthController());
  final kitController = Get.put(KitController());
  bool _isLoading = false;

  Individual? selectedIndividual;

  final TextEditingController _kitCodeController = TextEditingController();

  @override
  void initState() {
    kitController.fetchIndividualList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Add Kit",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
        ),
      ),
      body: widget.isScanning
          ? MobileScanner(
              allowDuplicates: false,
              onDetect: (barcode, args) {
                setState(() {
                  widget.isScanning = false;
                });
                if (barcode.rawValue == null) {
                  _showSnackBar(title: "Error", message: "Failed to scan Barcode");
                } else {
                  final String code = barcode.rawValue!;
                  if (code.length > 9 && code.length < 20) {
                    setState(() {
                      _kitCodeController.text = code;
                      //_addKit(code.trim());
                    });
                  } else {
                    _showSnackBar(title: "Error", message: "Invalid kit code");
                  }
                }
              })
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: ThemeColors.marginRegular,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  Text(
                    "Welcome to Genofax!",
                    style: textStyleSubHeading.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginSmall,
                  ),
                  Text(
                    "Let’s get started on your journey to better health. Please add your kit details to unlock the full potential of our services.",
                    style: textStyleSmall,
                  ),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: ThemeColors.colorTagBackground,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          ThemeColors.cornerRadiusRegular,
                        ),
                      ),
                      border: Border.all(
                        color: ThemeColors.colorSecondary,
                        width: 0.5,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: ThemeColors.marginMedium,
                      ),
                      child: GetX<KitController>(
                        builder: (controller) {
                          return controller.individualList.isNotEmpty
                              ? DropdownButton(
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_outlined,
                                    size: 25,
                                    color: ThemeColors.colorSecondary,
                                  ),
                                  dropdownColor: ThemeColors.colorTagBackground,
                                  underline: const SizedBox(),
                                  isExpanded: true,
                                  value: selectedIndividual,
                                  hint: Text(
                                    "${controller.individualList.first.name} ${controller.individualList.first.relation == "own" ? "(You)" : ""}",
                                    style: textStyleSmall,
                                  ),
                                  items: controller.individualList.map((individual) {
                                    return DropdownMenuItem(
                                      value: individual,
                                      child: Text(
                                        "${individual.name} ${individual.relation == "own" ? "(You)" : ""}",
                                        style: textStyleSmall,
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (individual) {
                                    setState(() {
                                      selectedIndividual = individual;
                                    });
                                  },
                                )
                              : LinearProgressIndicator(
                                  color: ThemeColors.colorPrimary,
                                  backgroundColor: Colors.transparent,
                                );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  CustomCard(
                    child: GestureDetector(
                      onTap: () {
                        selectedIndividual = null;
                        Get.to(() => const IndividualListPage());
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "To add a kit for a family member, please add them to your account first. ",
                          style: textStyleSmall,
                          children: <TextSpan>[
                            TextSpan(
                              text: ' Click here ',
                              style: TextStyle(
                                color: ThemeColors.colorAccent,
                              ),
                            ),
                            const TextSpan(
                              text: ' to add your family member.',
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  InputField(
                    hint: 'Locate the unique ID on your Genofax kit.',
                    isPassword: false,
                    textEditingController: _kitCodeController,
                  ),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        widget.isScanning = true;
                      });
                    },
                    color: ThemeColors.colorFocusBackground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        ThemeColors.cornerRadiusRegular,
                      ),
                    ),
                    minWidth: double.infinity,
                    elevation: ThemeColors.cardElevationRegular,
                    height: 40,
                    child: Text(
                      "Scan Kit Code",
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: Center(
                      child: MaterialButton(
                        onPressed: () {
                          if (!_isLoading) {
                            var kitCode = _kitCodeController.text.toString();
                            if (kitCode == "") {
                              _showSnackBar(
                                title: "Kit code required",
                                message: "Please enter your kit code",
                              );
                            } else {
                              if (selectedIndividual == null && kitController.individualList.isNotEmpty) {
                                selectedIndividual = kitController.individualList.first;
                              }
                              setState(() {
                                _isLoading = true;
                                _addKit(kitCode);
                              });
                            }
                          }
                        },
                        color: ThemeColors.colorMenuBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            ThemeColors.cornerRadiusRegular,
                          ),
                        ),
                        minWidth: 150,
                        height: 40,
                        elevation: ThemeColors.cardElevationRegular,
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                "Register Kit",
                                style: textStyleSmall.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: ThemeColors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraLarge,
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraLarge,
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraLarge,
                  ),
                  ContactUsCard(
                    onTap: () {
                      Get.to(() => const ContactUsPage());
                    },
                  ),
                  SizedBox(
                    height: ThemeColors.marginExtraLarge,
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _addKit(kitCode) async {
    var response = await KitRepository().addKit(
      kitCode: kitCode,
      individualId: selectedIndividual!.id,
    );
    if (response.statusCode == 200) {
      _showSnackBar(
        title: "Success",
        message: "Kit added successfully",
        isSuccess: true,
      );
      authController.fetchUserProfile();
      if (context.mounted) {
        Navigator.pop(context);
      }
    } else {
      setState(() {
        _isLoading = false;
      });
      var responseBody = jsonDecode(response.body);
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
  }

  void _showSnackBar({
    required String title,
    required String message,
    bool isSuccess = false,
  }) {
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
