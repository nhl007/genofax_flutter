import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../controller/auth_controller.dart';
import '../../theme/dimens.dart';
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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Verify Number",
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
        margin: const EdgeInsets.all(
          Dimens.marginRegular,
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
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.start,
                ),
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              Text(
                "OTP has been sent to your registered mobile number.",
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Please enter the OTP below:",
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  // Each field carries an 8px right margin, including the last.
                  const int fieldCount = 6;
                  const double fieldMargin = 8;
                  final double fieldWidth =
                      ((constraints.maxWidth / fieldCount) - fieldMargin)
                          .clamp(32.0, 48.0);
                  return OtpTextField(
                fieldWidth: fieldWidth,
                textStyle: theme.textTheme.titleMedium,
                enabled: !_isLoading,
                numberOfFields: fieldCount,
                borderWidth: 1,
                borderColor: theme.colorScheme.colorBackgroundDisabled.withValues(alpha: .8),
                focusedBorderColor: theme.colorScheme.colorHighlight,
                cursorColor: theme.colorScheme.colorHighlight,
                showFieldAsBox: true,
                onSubmit: (String verificationCode) {
                  otp = verificationCode;
                  if (!_isLoading) _verifyOTP();
                },
                  );
                },
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              MaterialButton(
                elevation: Dimens.cardElevationRegular,
                onPressed: () {
                  if (otp.length > 5) {
                    if (!_isLoading) _verifyOTP();
                  } else {
                    context.showSnackBar(title: "OTP Required", message: "Enter valid OTP");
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
                child: _isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: theme.colorScheme.colorTextInverse,
                        ),
                      )
                    : Text(
                        "Verify",
                        style: CommonTextStyle.titleSmall.copyWith(
                          color: theme.colorScheme.colorTextInverse,
                        ),
                      ),
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              Visibility(
                visible: !_isResendEnabled,
                child: Text(
                  "OTP expires in ${formatHHMMSS(_remainingSeconds)} seconds",
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              Visibility(
                visible: !_isResendEnabled,
                child: const SizedBox(
                  height: Dimens.marginMedium,
                ),
              ),
              Text(
                "Didn't receive the OTP?",
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              GestureDetector(
                onTap: () {
                  if (_isResendEnabled) {
                    _requestOTP();
                  }
                },
                child: Text(
                  "Resend OTP",
                  style: CommonTextStyle.titleMedium.copyWith(
                    color: _isResendEnabled ? theme.colorScheme.colorPrimary : theme.colorScheme.colorTextDisabled,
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
    final http.Response response;
    try {
      response = await AuthRepository().verifyOTP(otp: otp);
    } catch (error) {
      if (mounted) {
        setState(() => _isLoading = false);
        context.showError(error);
      }
      return;
    }
    if (response.statusCode == 200) {
      context.showSnackBar(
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
      context.showSnackBar(title: "Error", message: response.getErrorMessage());
    }
  }

  void _requestOTP() async {
    setState(() {
      _isLoading = true;
    });
    final http.Response response;
    try {
      response = await AuthRepository().requestOTP();
    } catch (error) {
      if (mounted) {
        setState(() => _isLoading = false);
        context.showError(error);
      }
      return;
    }
    if (response.statusCode == 200) {
      context.showSnackBar(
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
      context.showSnackBar(title: "Error", message: message);
    }
  }
}
