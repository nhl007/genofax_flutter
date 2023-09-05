import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';

class PhoneVerificationPage extends StatefulWidget {
  const PhoneVerificationPage({super.key});

  @override
  State<PhoneVerificationPage> createState() => _PhoneVerificationPageState();
}

class _PhoneVerificationPageState extends State<PhoneVerificationPage> {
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
      backgroundColor: MyTheme.colorBackground,
      appBar: AppBar(
        backgroundColor: MyTheme.colorPrimary,
        title: const Text("Phone number verification"),
      ),
      body: Container(
        margin: EdgeInsets.all(MyTheme.marginLarge),
        child: Column(
          children: [
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Text(
              "OTP has been sent to your registered mobile number. Please enter the OTP below:",
              style: textStyleRegular,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            OtpTextField(
              textStyle: TextStyle(
                color: MyTheme.colorTextDark,
                fontWeight: FontWeight.bold,
                fontSize: MyTheme.textSizeExtraLarge,
              ),
              enabled: !_isLoading,
              numberOfFields: 6,
              borderWidth: 2,
              fieldWidth: MediaQuery.of(context).size.width * 0.12,
              borderColor: MyTheme.colorLightGray.withOpacity(.8),
              focusedBorderColor: MyTheme.colorPrimary,
              cursorColor: MyTheme.colorPrimary,
              showFieldAsBox: true,
              onSubmit: (String verificationCode) {
                otp = verificationCode;
                if (!_isLoading) _verifyOTP();
              }, // end onSubmit
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            MaterialButton(
              onPressed: () {
                if (otp.length > 5){
                  if (!_isLoading) _verifyOTP();
                } else {
                  _showSnackBar(title: "OTP Required", message: "Enter valid OTP");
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
                      "Verify",
                      style: TextStyle(
                        color: MyTheme.white,
                        fontSize: MyTheme.textSizeRegular,
                      ),
                    ),
            ),
            SizedBox(
              height: MyTheme.marginLarge,
            ),
            Visibility(
              visible: !_isResendEnabled,
              child: Text(
                "OTP expires in ${formatHHMMSS(_remainingSeconds)} seconds",
                style: textStyleRegular,
              ),
            ),
            Visibility(
              visible: !_isResendEnabled,
              child: SizedBox(
                height: MyTheme.marginMedium,
              ),
            ),
            Text(
              "Didn't receive the OTP?",
              style: textStyleRegular,
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isResendEnabled = false;
                  _remainingSeconds = 179;
                  startTimer();
                });
              },
              child: Text(
                "Resend OTP",
                style: textStyleSubtitle.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _isResendEnabled ? MyTheme.colorPrimary : MyTheme.grey153,
                ),
              ),
            )
          ],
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

  void _verifyOTP() {
    setState(() {
      _isLoading = true;
    });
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
        Icons.error_outline,
        color: Colors.red,
      ),
    );
  }
}
