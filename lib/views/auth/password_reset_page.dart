import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';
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
            padding: EdgeInsets.only(left: MyTheme.marginRegular),
            icon: Image.asset(
              "assets/icons/ic_back_arrow.png",
              height: 40,
              width: 40,
              color: MyTheme.colorBackground,
            ),
            onPressed: () => Navigator.of(context).pop(),
          )),
      body: Container(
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
              height: 80,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            Text(
              "Forgot your password? No problem. Just let us know your email address and we will email you a password reset link that will allow you to choose a new one.",
              style: textStyleSmallLight,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            InputFieldLight(
              hint: 'Email',
              isPassword: false,
              textEditingController: _emailController,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            MaterialButton(
              onPressed: () {
                if (!_isLoading) _sendPasswordResetLink();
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
                      "Send password reset link".toUpperCase(),
                      style: TextStyle(
                          color: MyTheme.white,
                          fontSize: MyTheme.textSizeSmall),
                    ),
            )
          ],
        ),
      ),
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
        _showSnackBar(
            title: "Email send successfully",
            message: "We have sent an email to your given email address",
            isSuccess: true);
        Navigator.pop(context);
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
