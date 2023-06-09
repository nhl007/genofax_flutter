import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:get/get.dart';

import '../../model/user.dart';
import '../../my_theme.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../../widgets/input_field.dart';

class RegistrationPage extends StatefulWidget {
  String kitCode;

  RegistrationPage({Key? key, required this.kitCode}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  bool _isLoading = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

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
              height: MyTheme.marginExtraLarge,
            ),
            InputFieldLight(
              hint: 'Name',
              isPassword: false,
              textEditingController: _nameController,
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            InputFieldLight(
              hint: 'Email',
              isPassword: false,
              textEditingController: _emailController,
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            InputFieldLight(
              hint: 'Password',
              isPassword: true,
              textEditingController: _passwordController,
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            InputFieldLight(
              hint: 'Password Confirmation',
              isPassword: true,
              textEditingController: _confirmPasswordController,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            MaterialButton(
              onPressed: () {
                if (!_isLoading) _registerUser();
              },
              color: _isLoading ? MyTheme.darkGrey : MyTheme.colorPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              disabledColor: MyTheme.darkGrey,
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
                      "Registration".toUpperCase(),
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

  void _registerUser() async {
    var name = _nameController.text.toString();
    var email = _emailController.text.toString();
    var password = _passwordController.text.toString();
    var confirmPassword = _confirmPasswordController.text.toString();

    if (name.isEmpty) {
      _showSnackBar(title: "Name required", message: "Enter your name");
    } else if (email.isEmpty) {
      _showSnackBar(
          title: "Email required", message: "Enter your email address");
    } else if (password.isEmpty) {
      _showSnackBar(title: "Password required", message: "Enter password");
    } else if (password.length < 8) {
      _showSnackBar(
          title: "Password required",
          message: "Password must be at least 8 characters");
    } else if (confirmPassword.isEmpty) {
      _showSnackBar(
          title: "Password confirmation required",
          message: "Confirm your password");
    } else if (password != confirmPassword) {
      _showSnackBar(
          title: "Password Mismatched",
          message: "Confirmation password does not match with password");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response = await AuthRepository().registerUser(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: confirmPassword,
        code: widget.kitCode,
      );
      if (response.statusCode == 200) {
        _showSnackBar(
            title: "Successful",
            message: "Registration successful",
            isSuccess: true);
        var authResponse = authResponseFromJson(response.body);
        _saveUserToken(authResponse.access_token!);
        Variables.authToken = authResponse.access_token!;
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) {
          return MainPage();
        }));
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
          if (errorMessage is Iterable) {
            Map errorMap = responseBody['data'];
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
          } else {
            message = errorMessage;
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
              Icons.error_outline,
              color: Colors.red,
            ),
    );
  }

  void _saveUserToken(String accessToken) async {
    await Variables.sharedPreferences
        .setString(Constants.KEY_AUTH_TOKEN, accessToken);
  }
}
