import 'dart:convert';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../model/user.dart';
import '../../my_theme.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../../widgets/input_field.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({Key? key}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  bool _isLoading = false;
  bool _isCheckedPrivacyPolicy = false;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final List<Map<String, String>> countryList = [];

  final privacyPolicyText = 'I have read and agree with <u>terms & conditions</u>';


  @override
  void initState() {
    super.initState();
    prepareCountryPicker();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQueryData.fromView(WidgetsBinding.instance.platformDispatcher.views.single);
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
        padding: const EdgeInsets.symmetric(
          horizontal: 25,
        ),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints.tightFor(
              height: mq.size.height,
            ),
            child: SizedBox(
              height: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Image.asset(
                    "assets/images/ic_genofax_horizontal.png",
                    width: 250,
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: InputFieldLight(
                          title: "First name",
                          hint: "First name",
                          isPassword: false,
                          textEditingController: _firstNameController,
                        ),
                      ),
                      SizedBox(
                        width: MyTheme.marginSmall,
                      ),
                      Flexible(
                        child: InputFieldLight(
                          title: "Last name",
                          hint: "Last name",
                          isPassword: false,
                          textEditingController: _lastNameController,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  InputFieldLight(
                    title: "Email",
                    hint: "Email",
                    isPassword: false,
                    textEditingController: _emailController,
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Phone number",
                      style: textStyleNormal.copyWith(
                        color: MyTheme.white,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: MyTheme.colorBorder),
                        ),
                        width: MediaQuery.of(context).size.width * 0.28,
                        child: CountryCodePicker(
                          onChanged: print,
                          hideSearch: true,
                          dialogSize: Size(
                            MediaQuery.sizeOf(context).width * 0.2,
                            MediaQuery.sizeOf(context).height * 0.2,
                          ),
                          padding: EdgeInsets.zero,
                          initialSelection: 'AU',
                          showCountryOnly: false,
                          showOnlyCountryWhenClosed: false,
                          alignLeft: true,
                          countryList: countryList,
                          showDropDownButton: false,
                          textStyle: textStyleNormal.copyWith(color: MyTheme.white),
                          dialogBackgroundColor: MyTheme.colorBackground,
                        ),
                      ),
                      SizedBox(
                        width: MyTheme.marginSmall,
                      ),
                      Expanded(
                        child: InputFieldLight(
                          hint: "Phone number",
                          isPassword: false,
                          textEditingController: _phoneNumberController,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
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
                  InputFieldLight(
                    title: "Password Confirmation",
                    hint: "Password Confirmation",
                    isPassword: true,
                    textEditingController: _confirmPasswordController,
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                  Theme(
                    data: ThemeData(
                      unselectedWidgetColor: MyTheme.colorBorder,
                    ),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Html(
                        data: privacyPolicyText,
                        style: {
                          "body": htmlTextStyle.copyWith(
                            color: MyTheme.white,
                            fontSize: FontSize(
                              MyTheme.textSizeRegular,
                            ),
                          ),
                        },
                        onLinkTap: (url, _, __) {
                          if (url != null) {
                            _launchUrl(Uri.parse(url));
                          }
                        },
                      ),
                      dense: true,
                      value: _isCheckedPrivacyPolicy,
                      activeColor: MyTheme.colorPrimary,
                      checkColor: MyTheme.white,
                      onChanged: (isChecked) {
                        setState(() {
                          _isCheckedPrivacyPolicy = isChecked!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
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
                            "Create Account".toUpperCase(),
                            style: TextStyle(color: MyTheme.white, fontSize: MyTheme.textSizeSmall),
                          ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _registerUser() async {
    var name = _firstNameController.text.toString();
    var email = _emailController.text.toString();
    var password = _passwordController.text.toString();
    var confirmPassword = _confirmPasswordController.text.toString();

    if (name.isEmpty) {
      _showSnackBar(title: "Name required", message: "Enter your name");
    } else if (email.isEmpty) {
      _showSnackBar(title: "Email required", message: "Enter your email address");
    } else if (password.isEmpty) {
      _showSnackBar(title: "Password required", message: "Enter password");
    } else if (password.length < 8) {
      _showSnackBar(title: "Password required", message: "Password must be at least 8 characters");
    } else if (confirmPassword.isEmpty) {
      _showSnackBar(title: "Password confirmation required", message: "Confirm your password");
    } else if (password != confirmPassword) {
      _showSnackBar(title: "Password Mismatched", message: "Confirmation password does not match with password");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response = await AuthRepository().registerUser(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: confirmPassword,
        code: "",
      );
      if (response.statusCode == 200) {
        _showSnackBar(title: "Successful", message: "Registration successful", isSuccess: true);
        var authResponse = authResponseFromJson(response.body);
        _saveUserToken(authResponse.access_token!);
        Variables.authToken = authResponse.access_token!;
        if (context.mounted) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
            return const MainPage();
          }));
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
              Icons.error_outline,
              color: Colors.red,
            ),
    );
  }

  void _saveUserToken(String accessToken) async {
    await Variables.sharedPreferences.setString(Constants.KEY_AUTH_TOKEN, accessToken);
  }

  void prepareCountryPicker() {
    countryList.add(countryMap("Australia", "AU", "+61"));
    countryList.add(countryMap("Bangladesh", "BD", "+880"));
    countryList.add(countryMap("United States", "US", "+1"));
  }

  Map<String, String> countryMap(String name, String code, String dialCode) {
    return {"name": name, "code": code, "dial_code": dialCode};
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
