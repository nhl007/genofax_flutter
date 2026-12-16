import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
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

  /// Replaces the removed `allowDuplicates: false` option from mobile_scanner 2.x:
  /// onDetect can fire repeatedly before setState rebuilds, so guard re-entry.
  bool _scanHandled = false;

  Individual? selectedIndividual;

  final TextEditingController _kitCodeController = TextEditingController();

  @override
  void initState() {
    kitController.fetchIndividualList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Add Kit",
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
      body: widget.isScanning
          ? MobileScanner(
              onDetect: (BarcodeCapture capture) {
                if (_scanHandled) return;
                if (capture.barcodes.isEmpty) return;
                final String? rawValue = capture.barcodes.first.rawValue;
                _scanHandled = true;
                setState(() {
                  widget.isScanning = false;
                });
                if (rawValue == null) {
                  context.showSnackBar(title: "Error", message: "Failed to scan Barcode");
                } else {
                  final String code = rawValue;
                  if (code.length > 9 && code.length < 20) {
                    setState(() {
                      _kitCodeController.text = code;
                      //_addKit(code.trim());
                    });
                  } else {
                    context.showSnackBar(title: "Error", message: "Invalid kit code");
                  }
                }
              })
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: Dimens.marginRegular,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: Dimens.marginRegular,
                  ),
                  Text(
                    "Welcome to Genofax!",
                    style: theme.textTheme.headlineLarge,
                  ),
                  SizedBox(
                    height: Dimens.marginSmall,
                  ),
                  Text(
                    "Let’s get started on your journey to better health. Please add your kit details to unlock the full potential of our services.",
                    style: theme.textTheme.bodyMedium,
                  ),
                  SizedBox(
                    height: Dimens.marginRegular,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.colorBackgroundButton,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimens.cornerRadiusRegular,
                        ),
                      ),
                      border: Border.all(
                        color: theme.colorScheme.colorTertiary,
                        width: 0.5,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimens.marginMedium,
                      ),
                      child: GetX<KitController>(
                        builder: (controller) {
                          if (controller.individualList.isNotEmpty) {
                            selectedIndividual ??= controller.individualList.first;
                            return DropdownButton(
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_outlined,
                                    size: 25,
                                    color: theme.colorScheme.colorTertiary,
                                  ),
                                  dropdownColor: theme.colorScheme.colorBackgroundButton,
                                  underline: const SizedBox(),
                                  isExpanded: true,
                                  value: selectedIndividual,
                                  hint: Text(
                                    "${controller.individualList.first.name} ${controller.individualList.first.relation == "own" ? "(You)" : ""}",
                                    style: CommonTextStyle.bodyMedium.copyWith(
                                      color: theme.colorScheme.colorPrimary,
                                    ),
                                  ),
                                  items: controller.individualList.map((individual) {
                                    return DropdownMenuItem(
                                      value: individual,
                                      child: Text(
                                        "${individual.name} ${individual.relation == "own" ? "(You)" : ""}",
                                        style: CommonTextStyle.bodyMedium.copyWith(
                                          color: theme.colorScheme.colorPrimary,
                                          fontWeight: selectedIndividual == individual
                                              ? FontWeight.w700
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (individual) {
                                    setState(() {
                                      selectedIndividual = individual;
                                    });
                                  },
                                );
                          } else {
                            return LinearProgressIndicator(
                                  color: theme.colorScheme.colorPrimary,
                                  backgroundColor: Colors.transparent,
                                );
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Dimens.marginRegular,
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
                          style: theme.textTheme.bodyMedium,
                          children: <TextSpan>[
                            TextSpan(
                              text: ' Click here ',
                              style: TextStyle(
                                color: theme.colorScheme.colorHighlight,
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
                    height: Dimens.marginRegular,
                  ),
                  InputField(
                    hint: 'Locate the unique ID on your Genofax kit.',
                    isPassword: false,
                    textEditingController: _kitCodeController,
                  ),
                  SizedBox(
                    height: Dimens.marginRegular,
                  ),
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        widget.isScanning = true;
                      });
                    },
                    color: theme.colorScheme.colorBackgroundTertiary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Dimens.cornerRadiusRegular,
                      ),
                    ),
                    minWidth: double.infinity,
                    elevation: Dimens.cardElevationRegular,
                    height: 40,
                    child: Text(
                      "Scan Kit Code",
                      style: CommonTextStyle.titleSmall.copyWith(
                        color: theme.colorScheme.colorTextBody,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Dimens.marginRegular,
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
                              context.showSnackBar(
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
                        color: theme.colorScheme.colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            Dimens.cornerRadiusRegular,
                          ),
                        ),
                        minWidth: 150,
                        height: 40,
                        elevation: Dimens.cardElevationRegular,
                        child: _isLoading
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: theme.colorScheme.colorTextInverse,
                                ),
                              )
                            : Text(
                                "Register Kit",
                                style: CommonTextStyle.titleSmall.copyWith(
                                  color: theme.colorScheme.colorTextInverse,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Dimens.marginExtraLarge,
                  ),
                  SizedBox(
                    height: Dimens.marginExtraLarge,
                  ),
                  SizedBox(
                    height: Dimens.marginExtraLarge,
                  ),
                  ContactUsCard(
                    onTap: () {
                      Get.to(() => const ContactUsPage());
                    },
                  ),
                  SizedBox(
                    height: Dimens.marginExtraLarge,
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
      context.showSnackBar(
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
      context.showSnackBar(title: "Error", message: response.getErrorMessage());
    }
  }
}
