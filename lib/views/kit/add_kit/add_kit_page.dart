import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/repository/kit_repository.dart';
import 'package:genofax_flutter/views/kit/add_kit/individual_list_page.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../widgets/input_field.dart';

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
  bool _isScannerLoading = false;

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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            padding: EdgeInsets.only(left: MyTheme.marginRegular),
            icon: Image.asset(
              "assets/icons/ic_back_arrow.png",
              height: 40,
              width: 40,
              color: MyTheme.white,
            ),
            onPressed: () => Navigator.of(context).pop(),
          )),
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
                      _isScannerLoading = true;
                      _kitCodeController.text = code;
                      //_addKit(code.trim());
                    });
                  } else {
                    _showSnackBar(title: "Error", message: "Invalid kit code");
                  }
                }
              })
          : Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/background_auth_screen.png"),
                  fit: BoxFit.cover,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/ic_genofax_horizontal.png",
                    width: 290,
                    height: 100,
                  ),
                  SizedBox(
                    height: MyTheme.marginLarge,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: MyTheme.colorBorder),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MyTheme.marginMedium,
                      ),
                      child: GetX<KitController>(
                        builder: (controller) {
                          return controller.individualList.isNotEmpty
                              ? DropdownButton(
                                  underline: const SizedBox(),
                                  isExpanded: true,
                                  value: selectedIndividual,
                                  dropdownColor: MyTheme.colorMenuBackground,
                                  hint: Text(
                                    "${controller.individualList.first.name} ${controller.individualList.first.relation == "own" ? "(You)" : ""}",
                                    style: textStyleRegular.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  items: controller.individualList.map((individual) {
                                    return DropdownMenuItem(
                                      value: individual,
                                      child: Text(
                                        "${individual.name} ${individual.relation == "own" ? "(You)" : ""}",
                                        style: textStyleRegular.copyWith(
                                          color: MyTheme.white,
                                        ),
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
                                  color: MyTheme.colorPrimary,
                                  backgroundColor: Colors.transparent,
                                );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraSmall,
                  ),
                  GestureDetector(
                    onTap: () {
                      selectedIndividual = null;
                      Get.to(() => const IndividualListPage());
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "If you want to add kit for your family member, please add the family member first by",
                        style: textStyleSmall.copyWith(
                          color: MyTheme.white,
                          fontStyle: FontStyle.italic,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' clicking here',
                            style: TextStyle(
                              color: MyTheme.colorPrimary,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  InputFieldLight(
                    hint: 'Enter Kit Code',
                    isPassword: false,
                    textEditingController: _kitCodeController,
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  MaterialButton(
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
                    color: _isLoading ? MyTheme.darkGrey : MyTheme.colorPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    minWidth: double.infinity,
                    height: 45,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              backgroundColor: Colors.white,
                              strokeWidth: 3,
                              color: Colors.black,
                            ),
                          )
                        : Text(
                            "Add Kit".toUpperCase(),
                            style: TextStyle(
                              color: MyTheme.white,
                              fontSize: MyTheme.textSizeSmall,
                            ),
                          ),
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                  MaterialButton(
                    onPressed: () {
                      if (!_isScannerLoading) {
                        setState(() {
                          widget.isScanning = true;
                        });
                      }
                    },
                    color: MyTheme.colorBackground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    minWidth: double.infinity,
                    height: 45,
                    child: _isScannerLoading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              backgroundColor: MyTheme.colorPrimary,
                              strokeWidth: 3,
                              color: Colors.black,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.qr_code_scanner,
                              ),
                              SizedBox(
                                width: MyTheme.marginSmall,
                              ),
                              Text(
                                "Scan Kit Code".toUpperCase(),
                                style: TextStyle(color: MyTheme.colorTextDark, fontSize: MyTheme.textSizeSmall),
                              ),
                            ],
                          ),
                  ),
                  SizedBox(
                    height: MyTheme.marginLarge,
                  )
                ],
              ),
            ),
    );
  }

  Future<void> _addKit(kitCode) async {
    var response = await KitRepository().addKit(kitCode: kitCode, individualId: selectedIndividual!.id);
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
        _isScannerLoading = false;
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
