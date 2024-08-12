import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

import '../../controller/auth_controller.dart';
import '../../theme/style.dart';
import '../../repository/auth_repository.dart';

class PhoneVerificationPage extends StatefulWidget {
  const PhoneVerificationPage({super.key});

  @override
  State<PhoneVerificationPage> createState() => _PhoneVerificationPageState();
}

class _PhoneVerificationPageState extends State<PhoneVerificationPage> {
  var authController = Get.put(AuthController());

  bool _isLoading = false;
  bool _isResendEnabled = false;

  late Timer _timer;
  int _remainingSeconds = 179;

  String otp = "";

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.colorBackground,
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Verify Number",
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
      body: Container(
        margin: EdgeInsets.all(
          ThemeColors.marginRegular,
        ),
        child: CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Verify Mobile Number",
                  style: textStyleRegular.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              Text(
                "OTP has been sent to your registered mobile number.",
                style: textStyleSmall,
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Please enter the OTP below:",
                  style: textStyleSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              OtpTextField(
                textStyle: textStyleLarge.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                enabled: !_isLoading,
                numberOfFields: 6,
                borderWidth: 1,
                borderColor: ThemeColors.colorLightGray.withOpacity(.8),
                focusedBorderColor: ThemeColors.colorPrimary,
                cursorColor: ThemeColors.colorPrimary,
                showFieldAsBox: true,
                onSubmit: (String verificationCode) {
                  otp = verificationCode;
                  if (!_isLoading) _verifyOTP();
                }, // end onSubmit
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              MaterialButton(
                elevation: ThemeColors.cardElevationRegular,
                onPressed: () {
                  if (otp.length > 5) {
                    if (!_isLoading) _verifyOTP();
                  } else {
                    _showSnackBar(
                        title: "OTP Required", message: "Enter valid OTP");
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
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          backgroundColor: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                    : Text(
                        "Verify",
                        style: textStyleSmall.copyWith(
                          fontWeight: FontWeight.w700,
                          color: ThemeColors.white,
                        ),
                      ),
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              Visibility(
                visible: !_isResendEnabled,
                child: Text(
                  "OTP expires in ${formatHHMMSS(_remainingSeconds)} seconds",
                  style: textStyleSmall,
                ),
              ),
              Visibility(
                visible: !_isResendEnabled,
                child: SizedBox(
                  height: ThemeColors.marginMedium,
                ),
              ),
              Text(
                "Didn't receive the OTP?",
                style: textStyleSmall,
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              GestureDetector(
                onTap: () {
                  if (_isResendEnabled) {
                    _requestOTP();
                  }
                },
                child: Text(
                  "Resend OTP",
                  style: textStyleRegular.copyWith(
                    fontWeight: FontWeight.w700,
                    color: _isResendEnabled
                        ? ThemeColors.colorSecondary
                        : ThemeColors.grey153,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_remainingSeconds == 0) {
          setState(() {
            _isResendEnabled = true;
            timer.cancel();
          });
        } else {
          setState(() {
            _remainingSeconds--;
          });
        }
      },
    );
  }

  String formatHHMMSS(int seconds) {
    final hours = (seconds / 3600).truncate();
    seconds = (seconds % 3600).truncate();
    final minutes = (seconds / 60).truncate();

    final hoursStr = (hours).toString().padLeft(2, '0');
    final minutesStr = (minutes).toString().padLeft(2, '0');
    final secondsStr = (seconds % 60).toString().padLeft(2, '0');

    if (hours == 0) {
      return '$minutesStr:$secondsStr';
    }

    return '$hoursStr:$minutesStr:$secondsStr';
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _verifyOTP() async {
    setState(() {
      _isLoading = true;
    });
    var response = await AuthRepository().verifyOTP(otp: otp);
    if (response.statusCode == 200) {
      _showSnackBar(
        title: "Success",
        message: "Phone number successfully verified",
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

  void _requestOTP() async {
    setState(() {
      _isLoading = true;
    });
    var response = await AuthRepository().requestOTP();
    if (response.statusCode == 200) {
      _showSnackBar(
        title: "Success",
        message: "An OTP sent to your phone number",
        isSuccess: true,
      );
      setState(() {
        _isLoading = false;
        _isResendEnabled = false;
        _remainingSeconds = 179;
        startTimer();
      });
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
              Icons.error_outline,
              color: Colors.red,
            ),
    );
  }
}
