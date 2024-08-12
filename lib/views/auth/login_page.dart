import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/password_reset_page.dart';
import 'package:genofax_flutter/views/auth/registration_page.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:genofax_flutter/widgets/custom_switch.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../model/user.dart';
import '../../theme/style.dart';
import '../../widgets/input_field.dart';

class LoginPage extends StatefulWidget {
  String message;

  LoginPage({Key? key, this.message = ""}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _switchValue = true;
  bool _isLoading = false;

  //controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String errorMessage = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        color: ThemeColors.colorBackground,
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginLarge,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Image.asset(
              "assets/images/ic_genofax_horizontal.png",
              width: 250,
              color: ThemeColors.colorMenuBackground,
            ),
            const Spacer(),
            Text(
              "Gut Status Test Login",
              style: textStyleRegular.copyWith(
                color: ThemeColors.colorTextPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            InputField(
              title: "Email",
              hint: "Email",
              textEditingController: _emailController,
            ),
            SizedBox(
              height: ThemeColors.marginMedium,
            ),
            InputField(
              title: "Password",
              hint: "Password",
              isPassword: true,
              textEditingController: _passwordController,
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CustomSwitch(
                      value: _switchValue,
                      onChanged: (value) {
                        setState(() {
                          _switchValue = value;
                        });
                      },
                    ),
                    SizedBox(
                      width: ThemeColors.marginExtraSmall,
                    ),
                    Text(
                      "Remember me",
                      style: textStyleSmall,
                    ),
                  ],
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.to(() => const PasswordResetPage());
                    },
                    child: Text(
                      "Forgot your password?",
                      style: textStyleSmall,
                      textAlign: TextAlign.end,
                    ),
                  ),
                )
              ],
            ),
            Visibility(
              visible: errorMessage.isNotEmpty,
              child: SizedBox(
                height: ThemeColors.marginRegular,
              ),
            ),
            Visibility(
              visible: errorMessage.isNotEmpty,
              child: Container(
                padding: EdgeInsets.all(
                  ThemeColors.marginExtraSmall,
                ),
                decoration: BoxDecoration(
                  color: ThemeColors.colorDangerBackground,
                  borderRadius: BorderRadius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                  border: Border.all(
                    width: 0.5,
                    color: ThemeColors.colorDanger,
                  ),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          errorMessage = "";
                        });
                      },
                      child: Image.asset(
                        "assets/icons/ic_close.png",
                        height: 18,
                        width: 18,
                      ),
                    ),
                    SizedBox(
                      width: ThemeColors.marginSmall,
                    ),
                    Text(
                      errorMessage,
                      style: textStyleSmall.copyWith(
                        color: ThemeColors.colorDanger,
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            MaterialButton(
              onPressed: () {
                if (!_isLoading) _loginUser();
              },
              color: ThemeColors.colorButtonBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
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
                      "Log In",
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don’t have any account?",
                  style: textStyleSmall.copyWith(
                    color: ThemeColors.colorTextPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const RegistrationPage());
                  },
                  child: Text(
                    " Create Here",
                    style: textStyleRegular.copyWith(
                      color: ThemeColors.colorTextPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                _launchUrl(Uri.parse("https://www.genofax.com/privacy-policy"));
              },
              child: Html(
                data:
                    "By logging into Genofax®, you agree to our <br> <u>Terms of Services</u>",
                style: {
                  "body": htmlTextStyle.copyWith(
                    color: ThemeColors.colorTextPrimary,
                    fontSize: FontSize(
                      ThemeColors.textSizeSmall,
                    ),
                    textAlign: TextAlign.center,
                  ),
                },
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            )
          ],
        ),
      ),
    );
  }

  Future<void> _loginUser() async {
    var email = _emailController.text.toString();
    var password = _passwordController.text.toString();
    if (email == "") {
      _showSnackBar(
          title: "Email required", message: "Please enter your email address");
    } else if (password == "") {
      _showSnackBar(
          title: "Password required", message: "Please enter your password");
    } else if (password.length < 8) {
      _showSnackBar(
          title: "Invalid password",
          message: "Password must be at least 8 characters");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response =
          await AuthRepository().loginUser(email: email, password: password);
      if (response.statusCode == 200) {
        var authResponse = authResponseFromJson(response.body);
        Variables.authToken = authResponse.access_token!;
        if (_switchValue) {
          _saveUserToken(authResponse.access_token!);
        }
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (context) {
            return const MainPage();
          }), (route) => false);
        }
      } else {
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
        setState(() {
          _isLoading = false;
          errorMessage = message;
        });
        //_showSnackBar(title: "Error", message: message);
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

  void _saveUserToken(String accessToken) async {
    await Variables.sharedPreferences
        .setString(Constants.KEY_AUTH_TOKEN, accessToken);
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
