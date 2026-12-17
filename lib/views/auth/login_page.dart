import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/password_reset_page.dart';
import 'package:genofax_flutter/views/auth/registration_page.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:genofax_flutter/widgets/custom_switch.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../../model/user.dart';
import '../../theme/dimens.dart';
import '../../widgets/input_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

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
    final theme = Theme.of(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: Dimens.marginLarge),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        const Spacer(),
                        Image.asset(
                          "assets/images/ic_genofax_horizontal.png",
                          width: 250,
                          color: theme.colorScheme.colorTextBody,
                        ),
                        const Spacer(),
                        Text(
                          "Gut Status Test Login",
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(
                          height: Dimens.marginRegular,
                        ),
                        InputField(
                          title: "Email",
                          hint: "Email",
                          textEditingController: _emailController,
                        ),
                        const SizedBox(
                          height: Dimens.marginMedium,
                        ),
                        InputField(
                          title: "Password",
                          hint: "Password",
                          isPassword: true,
                          textEditingController: _passwordController,
                        ),
                        const SizedBox(
                          height: Dimens.marginRegular,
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
                                const SizedBox(
                                  width: Dimens.marginExtraSmall,
                                ),
                                Text(
                                  "Remember me",
                                  style: theme.textTheme.bodyMedium,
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
                                  style: theme.textTheme.bodyMedium,
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            )
                          ],
                        ),
                        Visibility(
                          visible: errorMessage.isNotEmpty,
                          child: const SizedBox(
                            height: Dimens.marginRegular,
                          ),
                        ),
                        Visibility(
                          visible: errorMessage.isNotEmpty,
                          child: Container(
                            padding: const EdgeInsets.all(
                              Dimens.marginExtraSmall,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.colorBackgroundWarning,
                              borderRadius: BorderRadius.circular(
                                Dimens.cornerRadiusRegular,
                              ),
                              border: Border.all(
                                width: 0.5,
                                color: theme.colorScheme.colorWarning,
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
                                const SizedBox(
                                  width: Dimens.marginSmall,
                                ),
                                Expanded(
                                  child: Text(
                                    errorMessage,
                                    style: CommonTextStyle.bodyMedium.copyWith(
                                      color: theme.colorScheme.colorTextWarning,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: Dimens.marginExtraLarge,
                        ),
                        MaterialButton(
                          onPressed: () {
                            if (!_isLoading) _loginUser();
                          },
                          color: theme.colorScheme.colorBackgroundButton,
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
                                    strokeWidth: 3,
                                    color: theme.colorScheme.colorPrimary,
                                  ),
                                )
                              : Text(
                                  "Log In",
                                  style: theme.textTheme.titleSmall,
                                ),
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have any account?",
                              style: theme.textTheme.bodyMedium,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const RegistrationPage());
                              },
                              child: Text(
                                " Create Here",
                                style: theme.textTheme.titleSmall,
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
                            data: "By logging into Genofax®, you agree to our <br> <u>Terms of Services</u>",
                            style: {
                              "body": CommonTextStyle.htmlBodyMedium.copyWith(
                                color: theme.colorScheme.colorTextBody,
                                textAlign: TextAlign.center,
                              ),
                            },
                          ),
                        ),
                        const SizedBox(
                          height: Dimens.marginExtraLarge,
                        )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Returns the access token, or null when the payload is not the shape the
  /// app expects. The previous `access_token!` threw on any 200 without one.
  String? _readAccessToken(String body) {
    try {
      final String? token = authResponseFromJson(body).access_token;
      return (token == null || token.isEmpty) ? null : token;
    } catch (error) {
      debugPrint('Could not read the login response: $error');
      return null;
    }
  }

  Future<void> _loginUser() async {
    var email = _emailController.text.toString();
    var password = _passwordController.text.toString();
    if (email == "") {
      context.showSnackBar(title: "Email required", message: "Please enter your email address");
    } else if (password == "") {
      context.showSnackBar(title: "Password required", message: "Please enter your password");
    } else if (password.length < 8) {
      context.showSnackBar(title: "Invalid password", message: "Password must be at least 8 characters");
    } else {
      setState(() {
        _isLoading = true;
      });
      final http.Response response;
      try {
        response = await AuthRepository().loginUser(email: email, password: password);
      } catch (error) {
        if (mounted) {
          setState(() => _isLoading = false);
          context.showError(error);
        }
        return;
      }
      if (response.statusCode == 200) {
        final String? accessToken = _readAccessToken(response.body);
        if (accessToken == null) {
          if (mounted) {
            setState(() => _isLoading = false);
            context.showSnackBar(
              title: "Login failed",
              message: "The server did not return a session. Please try again.",
            );
          }
          return;
        }
        Variables.authToken = accessToken;
        if (_switchValue) {
          _saveUserToken(accessToken);
        }
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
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
        //context.showSnackBar(title: "Error", message: message);
      }
    }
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
