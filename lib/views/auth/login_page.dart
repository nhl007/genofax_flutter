import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/password_reset_page.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../model/user.dart';
import '../../my_theme.dart';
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
            const Spacer(),
            const Spacer(),
            Image.asset(
              "assets/images/ic_genofax_horizontal.png",
              width: 250,
            ),
            Visibility(
              visible: widget.message.isNotEmpty,
              child: SizedBox(
                height: MyTheme.marginRegular,
              ),
            ),
            Visibility(
              visible: widget.message.isNotEmpty,
              child: Container(
                decoration: BoxDecoration(
                  color: MyTheme.colorPrimary.withOpacity(0.80),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      MyTheme.cornerRadiusRegular,
                    ),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(
                    MyTheme.marginSmall,
                  ),
                  child: Text(
                    widget.message,
                    style: textStyleRegular.copyWith(
                      color: MyTheme.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            InputFieldLight(
              title: "Email",
              hint: "Email",
              textEditingController: _emailController,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            InputFieldLight(
              title: "Password",
              hint: "Password",
              isPassword: true,
              textEditingController: _passwordController,
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CupertinoSwitch(
                      value: _switchValue,
                      onChanged: (value) {
                        setState(() {
                          _switchValue = value;
                        });
                      },
                    ),
                    SizedBox(
                      width: MyTheme.marginExtraSmall,
                    ),
                    Text(
                      "Remember me",
                      style: textStyleRegularLight,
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
                      style: textStyleRegularLight.copyWith(
                        decoration: TextDecoration.underline,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            MaterialButton(
              onPressed: () {
                if (!_isLoading) _loginUser();
              },
              color: _isLoading ? MyTheme.darkGrey : MyTheme.colorPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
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
                      "Login".toUpperCase(),
                      style: TextStyle(color: MyTheme.white, fontSize: MyTheme.textSizeSmall),
                    ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                _launchUrl(Uri.parse("https://www.genofax.com/privacy-policy"));
              },
              child: Html(
                data: "By logging into genofax®, you agree <br> to our <u>terms of service</u>".toUpperCase(),
                style: {
                  "body": htmlTextStyle.copyWith(
                    color: MyTheme.white,
                    fontSize: FontSize(
                      MyTheme.textSizeSmall,
                    ),
                    textAlign: TextAlign.center,
                  ),
                },
              ),
            ),
            const Spacer()
          ],
        ),
      ),
    );
  }

  Future<void> _loginUser() async {
    var email = _emailController.text.toString();
    var password = _passwordController.text.toString();
    if (email == "") {
      _showSnackBar(title: "Email required", message: "Please enter your email address");
    } else if (password == "") {
      _showSnackBar(title: "Password required", message: "Please enter your password");
    } else if (password.length < 8) {
      _showSnackBar(title: "Invalid password", message: "Password must be at least 8 characters");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response = await AuthRepository().loginUser(email: email, password: password);
      if (response.statusCode == 200) {
        var authResponse = authResponseFromJson(response.body);
        Variables.authToken = authResponse.access_token!;
        if (_switchValue) {
          _saveUserToken(authResponse.access_token!);
        }
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
            return const MainPage();
          }), (route) => false);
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

  void _saveUserToken(String accessToken) async {
    await Variables.sharedPreferences.setString(Constants.KEY_AUTH_TOKEN, accessToken);
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
