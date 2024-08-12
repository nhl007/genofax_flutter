import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:get/get.dart';

import '../../theme/style.dart';
import '../../widgets/input_field.dart';

class PasswordResetPage extends StatefulWidget {
  const PasswordResetPage({Key? key}) : super(key: key);

  @override
  State<PasswordResetPage> createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
  bool _isLoading = false;

  //controllers
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            padding: EdgeInsets.only(
              left: ThemeColors.marginRegular,
            ),
            icon: Image.asset(
              "assets/icons/ic_back_arrow.png",
              height: 25,
              width: 25,
            ),
            onPressed: () => Navigator.of(context).pop(),
          )),
      body: Container(
        color: ThemeColors.colorBackground,
        padding: const EdgeInsets.symmetric(
          horizontal: 25,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            Image.asset(
              "assets/images/ic_genofax_horizontal.png",
              width: 250,
              color: ThemeColors.colorMenuBackground,
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            Text(
              "Forgot Password",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            Text(
              "Forgot your password? No problem. Just let us know your email address and we will email you a password reset link that will allow you to choose a new one.",
              style: textStyleSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            InputField(
              title: "Email",
              hint: "Email",
              isPassword: false,
              textEditingController: _emailController,
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            MaterialButton(
              onPressed: () {
                if (!_isLoading) _sendPasswordResetLink();
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              color: ThemeColors.colorButtonBackground,
              elevation: 1,
              minWidth: 150,
              height: 50,
              child: _isLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        backgroundColor: ThemeColors.colorBackground,
                        strokeWidth: 3,
                        color: ThemeColors.colorTextPrimary,
                      ),
                    )
                  : Text(
                      "Reset Password",
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
          ),
          backgroundColor: ThemeColors.colorDialogBackground,
          child: Padding(
            padding: EdgeInsets.all(
              ThemeColors.marginRegular,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: ThemeColors.colorSuccess,
                  size: 50,
                ),
                SizedBox(height: ThemeColors.marginRegular),
                Text(
                  'An email has been sent with password reset link to reset your password. Please follow up the email to continue.',
                  textAlign: TextAlign.center,
                  style: textStyleSmall,
                ),
                SizedBox(height: ThemeColors.marginLarge),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  color: ThemeColors.colorButtonBackground,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  elevation: 1,
                  minWidth: 150,
                  height: 50,
                  child: Text(
                    "Close",
                    style: textStyleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _sendPasswordResetLink() async {
    var email = _emailController.text.toString();
    if (email.isEmpty) {
      _showSnackBar(
          title: "Email required",
          message: "Please enter your registered email address");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response =
          await AuthRepository().sendPasswordResetEmail(email: email);

      if (response.statusCode == 200) {
        if (context.mounted) {
          showSuccessDialog(context);
        }
      } else {
        setState(() {
          _isLoading = false;
        });
        var responseBody = jsonDecode(response.body);
        var message = "message";
        if (responseBody['message'] != null) {
          message = responseBody['message'];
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
