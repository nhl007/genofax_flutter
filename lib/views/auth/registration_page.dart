import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/login_page.dart';
import 'package:get/get.dart';

import '../../model/country.dart';
import '../../model/user.dart';
import '../../my_theme.dart';
import '../../widgets/input_field.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({Key? key}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  bool _isLoading = false;
  bool _isCheckedPrivacyPolicy = false;
  bool _isCheckedTermsAndConditions = false;

  bool _isPasswordEightCharacters = false;
  bool _hasPasswordOneNumber = false;
  bool _hasPasswordOnSpacialChar = false;
  bool _hasPasswordOneUppercase = false;
  bool _hasPasswordOneLowercase = false;
  bool _isPasswordValid = false;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _countryList = <Country>[];
  late Country _selectedCountry;
  final privacyPolicyText =
      'I have read and agree with <u>terms & conditions</u>';

  onPasswordChanged(String password) {
    final numericRegex = RegExp(r'[0-9]');
    final uppercaseRegex = RegExp(r'[A-Z]');
    final lowercaseRegex = RegExp(r'[a-z]');
    final specialCharRegex = RegExp(r'[!@#%^&*()_,.+=|/<>?";:`{}\[\]~-]');

    setState(() {
      _hasPasswordOneNumber = false;
      if (numericRegex.hasMatch(password)) {
        _hasPasswordOneNumber = true;
      }

      _hasPasswordOnSpacialChar = false;
      if (specialCharRegex.hasMatch(password)) {
        _hasPasswordOnSpacialChar = true;
      }

      _hasPasswordOneUppercase = false;
      if (uppercaseRegex.hasMatch(password)) {
        _hasPasswordOneUppercase = true;
      }

      _hasPasswordOneLowercase = false;
      if (lowercaseRegex.hasMatch(password)) {
        _hasPasswordOneLowercase = true;
      }

      _isPasswordEightCharacters = false;
      if (password.length >= 8) {
        _isPasswordEightCharacters = true;
      }

      _isPasswordValid = _isPasswordEightCharacters &&
          _hasPasswordOneLowercase &&
          _hasPasswordOneUppercase &&
          _hasPasswordOneNumber &&
          _hasPasswordOnSpacialChar;
    });
  }

  @override
  void initState() {
    super.initState();
    prepareCountryPicker();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: MyTheme.backArrowSize,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginLarge,
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  Image.asset(
                    "assets/images/ic_genofax_horizontal.png",
                    width: 250,
                    color: MyTheme.colorMenuBackground,
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: InputField(
                          title: "First name",
                          hint: "First name",
                          textEditingController: _firstNameController,
                        ),
                      ),
                      SizedBox(
                        width: MyTheme.marginSmall,
                      ),
                      Flexible(
                        child: InputField(
                          title: "Last name",
                          hint: "Last name",
                          textEditingController: _lastNameController,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  InputField(
                    title: "Email",
                    hint: "Email",
                    textEditingController: _emailController,
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Phone number",
                      style: textStyleSmall,
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          _showCountryPickerDialog(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              MyTheme.cornerRadiusRegular,
                            ),
                            color: MyTheme.white,
                            border: Border.all(
                              color: MyTheme.colorSecondary,
                              width: 0.5,
                            ),
                          ),
                          height: 45,
                          width: 100,
                          child: Center(
                            child: Text(
                              '${_selectedCountry.countryFlag}  ${_selectedCountry.dialCode}',
                              style: textStyleSmall,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: MyTheme.marginSmall,
                      ),
                      Expanded(
                        child: InputField(
                          hint: "Phone number",
                          isPhone: true,
                          textEditingController: _phoneNumberController,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  InputField(
                    title: "Password",
                    hint: "Password",
                    isPassword: true,
                    textEditingController: _passwordController,
                    onTextChanged: onPasswordChanged,
                  ),
                  Visibility(
                    visible: !_isPasswordValid,
                    child: Column(
                      children: [
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Row(
                          children: [
                            Icon(
                              _isPasswordEightCharacters
                                  ? Icons.check
                                  : Icons.close,
                              color: _isPasswordEightCharacters
                                  ? MyTheme.colorPrimary
                                  : MyTheme.colorDanger,
                              size: 18,
                            ),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            Text(
                              "8 characters minimum",
                              style: textStyleSmall.copyWith(
                                color: _isPasswordEightCharacters
                                    ? MyTheme.colorPrimary
                                    : MyTheme.colorDanger,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Row(
                          children: [
                            Icon(
                              _hasPasswordOneLowercase
                                  ? Icons.check
                                  : Icons.close,
                              color: _hasPasswordOneLowercase
                                  ? MyTheme.colorPrimary
                                  : MyTheme.colorDanger,
                              size: 18,
                            ),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            Text(
                              "One lowercase character",
                              style: textStyleSmall.copyWith(
                                color: _hasPasswordOneLowercase
                                    ? MyTheme.colorPrimary
                                    : MyTheme.colorDanger,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Row(
                          children: [
                            Icon(
                              _hasPasswordOneUppercase
                                  ? Icons.check
                                  : Icons.close,
                              color: _hasPasswordOneUppercase
                                  ? MyTheme.colorPrimary
                                  : MyTheme.colorDanger,
                              size: 18,
                            ),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            Text(
                              "One uppercase character",
                              style: textStyleSmall.copyWith(
                                color: _hasPasswordOneUppercase
                                    ? MyTheme.colorPrimary
                                    : MyTheme.colorDanger,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Row(
                          children: [
                            Icon(
                              _hasPasswordOneNumber ? Icons.check : Icons.close,
                              color: _hasPasswordOneNumber
                                  ? MyTheme.colorPrimary
                                  : MyTheme.colorDanger,
                              size: 18,
                            ),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            Text(
                              "One number",
                              style: textStyleSmall.copyWith(
                                color: _hasPasswordOneNumber
                                    ? MyTheme.colorPrimary
                                    : MyTheme.colorDanger,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Row(
                          children: [
                            Icon(
                              _hasPasswordOnSpacialChar
                                  ? Icons.check
                                  : Icons.close,
                              color: _hasPasswordOnSpacialChar
                                  ? MyTheme.colorPrimary
                                  : MyTheme.colorDanger,
                              size: 18,
                            ),
                            SizedBox(
                              width: MyTheme.marginSmall,
                            ),
                            Text(
                              "One special character",
                              style: textStyleSmall.copyWith(
                                color: _hasPasswordOnSpacialChar
                                    ? MyTheme.colorPrimary
                                    : MyTheme.colorDanger,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  InputField(
                    title: "Password Confirmation",
                    hint: "Password Confirmation",
                    isPassword: true,
                    textEditingController: _confirmPasswordController,
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: MyTheme.marginMedium,
              ),
              child: Column(
                children: [
                  Theme(
                    data: ThemeData(
                      unselectedWidgetColor: MyTheme.colorBorder,
                    ),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        "I have read and agree to the Privacy Policy",
                        style: textStyleSmall,
                      ),
                      dense: true,
                      value: _isCheckedPrivacyPolicy,
                      activeColor: MyTheme.colorPrimary,
                      checkColor: MyTheme.white,
                      onChanged: (isChecked) {
                        if (isChecked == true) {
                          showPrivacyPolicyDialog(context, true);
                        } else {
                          setState(() {
                            _isCheckedPrivacyPolicy = false;
                          });
                        }
                      },
                    ),
                  ),
                  Theme(
                    data: ThemeData(
                      unselectedWidgetColor: MyTheme.colorBorder,
                    ),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                          "I have read and agree to the Terms and Conditions",
                          style: textStyleSmall),
                      dense: true,
                      value: _isCheckedTermsAndConditions,
                      activeColor: MyTheme.colorPrimary,
                      checkColor: MyTheme.white,
                      onChanged: (isChecked) {
                        if (isChecked == true) {
                          showPrivacyPolicyDialog(context, false);
                        } else {
                          setState(() {
                            _isCheckedTermsAndConditions = false;
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: MyTheme.marginLarge,
              ),
              child: Column(
                children: [
                  MaterialButton(
                    onPressed: () {
                      if (!_isLoading) _registerUser();
                    },
                    color: MyTheme.colorButtonBackground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        MyTheme.cornerRadiusRegular,
                      ),
                    ),
                    elevation: 1,
                    minWidth: 150,
                    height: 50,
                    child: _isLoading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              backgroundColor: MyTheme.colorBackground,
                              strokeWidth: 3,
                              color: MyTheme.colorTextDark,
                            ),
                          )
                        : Text(
                            "Create Account",
                            style: textStyleSmall.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: textStyleRegular.copyWith(color: MyTheme.white),
                      ),
                      SizedBox(
                        width: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Get.to(() => LoginPage());
                        },
                        child: Text(
                          "Log in",
                          style: textStyleRegular.copyWith(
                            color: MyTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
          ],
        ),
      ),
    );
  }

  void _registerUser() async {
    var firstname = _firstNameController.text.toString();
    var lastname = _lastNameController.text.toString();
    var email = _emailController.text.toString();
    var phone = _phoneNumberController.text.toString();
    var password = _passwordController.text.toString();
    var confirmPassword = _confirmPasswordController.text.toString();

    if (firstname.isEmpty) {
      _showSnackBar(
          title: "First name required", message: "Enter your first name");
    } else if (lastname.isEmpty) {
      _showSnackBar(
          title: "Last name required", message: "Enter your last name");
    } else if (email.isEmpty) {
      _showSnackBar(
          title: "Email required", message: "Enter your email address");
    } else if (phone.isEmpty) {
      _showSnackBar(
          title: "Phone number required", message: "Enter your phone number");
    } else if (password.isEmpty) {
      _showSnackBar(title: "Password required", message: "Enter password");
    } else if (password.length < 8) {
      _showSnackBar(
          title: "Password required",
          message: "Password must be at least 8 characters");
    } else if (!_isPasswordValid) {
      _showSnackBar(
          title: "Valid password required",
          message: "Please enter valid password");
    } else if (confirmPassword.isEmpty) {
      _showSnackBar(
          title: "Password confirmation required",
          message: "Confirm your password");
    } else if (password != confirmPassword) {
      _showSnackBar(
          title: "Password Mismatched",
          message: "Confirmation password does not match with password");
    } else if (!_isCheckedPrivacyPolicy) {
      _showSnackBar(
          title: "Attention required",
          message: "You have to accept our privacy policy");
    } else if (!_isCheckedTermsAndConditions) {
      _showSnackBar(
          title: "Attention required",
          message: "You have to accept our terms & conditions");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response = await AuthRepository().registerUser(
        name: "$firstname $lastname",
        email: email,
        password: password,
        passwordConfirmation: confirmPassword,
        phone: "${_selectedCountry.dialCode}$phone",
      );
      if (response.statusCode == 200) {
        var authResponse = authResponseFromJson(response.body);
        _showSnackBar(
            title: "Successful",
            message: authResponse.message.toString(),
            isSuccess: true);
        if (context.mounted) {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) {
            return LoginPage(
              message: authResponse.message.toString(),
            );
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

  void prepareCountryPicker() {
    _countryList.add(Country(
        name: "United States",
        countryCode: "US",
        dialCode: "+1",
        countryFlag: "🇺🇸"));
    _countryList.add(Country(
        name: "Australia",
        countryCode: "AU",
        dialCode: "+61",
        countryFlag: "🇦🇺"));
    _countryList.add(Country(
        name: "Bangladesh",
        countryCode: "BD",
        dialCode: "+880",
        countryFlag: "🇧🇩"));

    _selectedCountry = _countryList.first;
  }

  String getPrivacyPolicyFilename() {
    if (Variables.isUserFromUSA) {
      return Constants.PRIVACY_POLICY_US;
    } else {
      return Constants.PRIVACY_POLICY_AU;
    }
  }

  String getTermsAndConditionsFilename() {
    if (Variables.isUserFromUSA) {
      return Constants.TERMS_AND_CONDITIONS_US;
    } else {
      return Constants.TERMS_AND_CONDITIONS_AU;
    }
  }

  void showPrivacyPolicyDialog(
      BuildContext context, bool isPrivacyPolicy) async {
    try {
      final privacyPolicyContent = await rootBundle.loadString(isPrivacyPolicy
          ? getPrivacyPolicyFilename()
          : getTermsAndConditionsFilename());
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              insetPadding: EdgeInsets.zero,
              content: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.height * 0.7,
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginMedium,
                  vertical: MyTheme.marginExtraSmall,
                ),
                decoration: BoxDecoration(
                  color: MyTheme.colorBackground,
                  borderRadius: BorderRadius.circular(
                    MyTheme.cornerRadiusRegular,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Html(
                            data: privacyPolicyContent,
                            style: {
                              "body": htmlTextStyle.copyWith(
                                color: MyTheme.colorTextDark,
                              ),
                            },
                          ),
                        ),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        MaterialButton(
                          elevation: 0,
                          hoverElevation: 0,
                          focusElevation: 0,
                          highlightElevation: 0,
                          minWidth: 100,
                          height: 40,
                          color: MyTheme.colorBackground,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              MyTheme.cornerRadiusRegular,
                            ),
                            side: BorderSide(
                              color: MyTheme.colorDisabledBackground,
                              width: 0.5,
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            "Decline",
                            style: textStyleSmall.copyWith(
                              color: MyTheme.colorItemDisabled,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: MyTheme.marginExtraSmall,
                        ),
                        MaterialButton(
                          elevation: 0,
                          hoverElevation: 0,
                          focusElevation: 0,
                          highlightElevation: 0,
                          minWidth: 100,
                          height: 40,
                          color: MyTheme.colorMenuBackground,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              MyTheme.cornerRadiusRegular,
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                            setState(() {
                              if (isPrivacyPolicy) {
                                _isCheckedPrivacyPolicy = true;
                              } else {
                                _isCheckedTermsAndConditions = true;
                              }
                            });
                          },
                          child: Text(
                            "Accept",
                            style: textStyleSmall.copyWith(
                              color: MyTheme.white,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      }
    } catch (e) {
      // Handle the error (e.g., show an error message)
      print('Error: $e');
    }
  }

  void _showCountryPickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          content: Container(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginMedium,
              vertical: MyTheme.marginMedium,
            ),
            decoration: BoxDecoration(
              color: MyTheme.colorBackground,
              borderRadius: BorderRadius.circular(
                MyTheme.cornerRadiusRegular,
              ),
            ),
            width: MediaQuery.of(context).size.width * 0.7,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Select a Country",
                    style: textStyleRegular.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginSmall,
                  ),
                  ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: _countryList.map((Country country) {
                      return ListTile(
                        leading: Text(
                          country.countryFlag,
                          style: textStyleRegular.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        title: Row(
                          children: [
                            Text(
                              "${country.name} (${country.countryCode})",
                              style: textStyleSmall,
                            ),
                            const Spacer(),
                            Text(
                              country.dialCode,
                              style: textStyleSmall,
                            )
                          ],
                        ),
                        onTap: () {
                          setState(() {
                            _selectedCountry = country;
                          });
                          Navigator.of(context).pop(); // Close the dialog
                        },
                      );
                    }).toList(),
                  )
                ],
              ),
            ),
          ),
        );
      },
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
              MyTheme.cornerRadiusRegular,
            ),
          ),
          backgroundColor: MyTheme.colorDialogBackground,
          child: Padding(
            padding: EdgeInsets.all(
              MyTheme.marginRegular,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: MyTheme.colorSuccess,
                  size: 50,
                ),
                SizedBox(height: MyTheme.marginRegular),
                Text(
                  'Account registered successfully. An email has been sent to verify your account. Please follow up the email to continue.',
                  textAlign: TextAlign.center,
                  style: textStyleSmall,
                ),
                SizedBox(height: MyTheme.marginLarge),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  color: MyTheme.colorButtonBackground,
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
}
