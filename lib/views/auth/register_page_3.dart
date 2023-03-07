import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/auth/registration_page.dart';
import 'package:genofax_flutter/widgets/input_field.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../repository/kit_repository.dart';

class RegisterPage3 extends StatefulWidget {
  const RegisterPage3({Key? key}) : super(key: key);

  @override
  State<RegisterPage3> createState() => _RegisterPage3State();
}

class _RegisterPage3State extends State<RegisterPage3> {
  bool _isLoading = false;
  bool _isScanning = false;
  bool _isTyping = false;
  bool _isScannerLoading = false;

  final TextEditingController _kitCodeController = TextEditingController();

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
              color: MyTheme.colorBackground,
            ),
            onPressed: () => Navigator.of(context).pop(),
          )),
      body: _isScanning
          ? MobileScanner(
              allowDuplicates: false,
              onDetect: (barcode, args) {
                setState(() {
                  _isScanning = false;
                });
                if (barcode.rawValue == null) {
                  _showSnackBar(
                      title: "Error", message: "Failed to scan Barcode");
                } else {
                  final String code = barcode.rawValue!;
                  print("QR Code Result: $code");
                  if (code.length > 9 && code.length < 20) {
                    setState(
                      () {
                        _isScannerLoading = true;
                        _verifyKitCode(code.trim());
                      },
                    );
                  } else {
                    _showSnackBar(title: "Error", message: "Invalid kit code");
                  }
                }
              },
            )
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
                  SizedBox(
                    height: MyTheme.marginExtraLarge,
                  ),
                  Text(
                    "We’d like to access your camera",
                    style: TextStyle(
                      fontFamily: 'Wulkan',
                      fontSize: MyTheme.textSizeHeadingSmall,
                      color: MyTheme.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                  Text(
                    "This will allow you to scan your Kit ID",
                    style: TextStyle(
                      fontSize: MyTheme.textSizeLarge,
                      color: MyTheme.white,
                    ),
                  ),
                  SizedBox(height: MyTheme.marginExtraLarge),
                  Visibility(
                    visible: _isTyping,
                    child: Column(
                      children: [
                        InputFieldLight(
                          hint: 'Enter Kit Code',
                          isPassword: false,
                          textEditingController: _kitCodeController,
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        MaterialButton(
                          onPressed: () {
                            if (!_isLoading) {
                              var kitCode = _kitCodeController.text.toString();
                              if (kitCode == "") {
                                _showSnackBar(
                                    title: "Kit code required",
                                    message: "Please enter your kit");
                              } else {
                                setState(() {
                                  _isLoading = true;
                                  _verifyKitCode(kitCode);
                                });
                              }
                            }
                          },
                          color: _isLoading
                              ? MyTheme.darkGrey
                              : MyTheme.colorPrimary,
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
                                      fontSize: MyTheme.textSizeSmall),
                                ),
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                      ],
                    ),
                  ),
                  MaterialButton(
                    onPressed: () {
                      if (!_isScannerLoading) {
                        setState(() {
                          _isScanning = true;
                        });
                      }
                    },
                    color: MyTheme.colorPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    minWidth: double.infinity,
                    height: 45,
                    child: Text(
                      "Enable Camera Access".toUpperCase(),
                      style: TextStyle(
                          color: MyTheme.white,
                          fontSize: MyTheme.textSizeSmall),
                    ),
                  ),
                  SizedBox(height: MyTheme.marginMedium),
                  Visibility(
                    visible: !_isTyping,
                    child: MaterialButton(
                        onPressed: () {
                          setState(() {
                            _isTyping = true;
                          });
                        },
                        color: MyTheme.colorBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        minWidth: double.infinity,
                        height: 45,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/icons/ic_keyboard.png",
                              width: 18,
                              height: 18,
                            ),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            Text(
                              "Enter kit id manually".toUpperCase(),
                              style: TextStyle(
                                  color: MyTheme.colorTextDark,
                                  fontSize: MyTheme.textSizeSmall),
                            ),
                          ],
                        )),
                  ),
                  SizedBox(
                    height: MyTheme.marginLarge,
                  )
                ],
              ),
            ),
    );
  }

  Future<void> _verifyKitCode(kitCode) async {
    var response = await KitRepository().verifyKitCode(kitCode: kitCode);
    if (response.statusCode == 200) {
      _showSnackBar(
        title: "Success",
        message: "Kit code is valid",
        isSuccess: true,
      );
      Get.to(
        () => RegistrationPage(
          kitCode: kitCode,
        ),
      );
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
        message = responseBody['data'].toString();
      }
      _showSnackBar(title: "Error", message: message);
    }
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
