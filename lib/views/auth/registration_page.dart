import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/error_reporter.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/login_page.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../model/country.dart';
import '../../theme/dimens.dart';
import '../../widgets/input_field.dart';
import '../../widgets/password_requirements.dart';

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
  final TextEditingController _confirmPasswordController = TextEditingController();

  final _countryList = <Country>[];
  late Country _selectedCountry;
  final privacyPolicyText = 'I have read and agree with <u>terms & conditions</u>';

  void onPasswordChanged(String password) {
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(password);
    final hasSpecialChar = RegExp(r'[!@#%^&*()_,.+=|/<>?";:`{}\[\]~-]').hasMatch(password);
    final isEightCharacters = password.length >= 8;

    setState(() {
      _hasPasswordOneNumber = hasNumber;
      _hasPasswordOneUppercase = hasUppercase;
      _hasPasswordOneLowercase = hasLowercase;
      _hasPasswordOnSpacialChar = hasSpecialChar;
      _isPasswordEightCharacters = isEightCharacters;

      _isPasswordValid = isEightCharacters && hasNumber && hasUppercase && hasLowercase && hasSpecialChar;
    });
  }

  @override
  void initState() {
    super.initState();
    prepareCountryPicker();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(
              height: Dimens.marginExtraLarge,
            ),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Dimens.marginLarge,
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: Dimens.marginRegular,
                  ),
                  Image.asset(
                    "assets/images/ic_genofax_horizontal.png",
                    width: 250,
                    color: theme.colorScheme.colorTextBody,
                  ),
                  const SizedBox(
                    height: Dimens.marginRegular,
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
                      const SizedBox(
                        width: Dimens.marginSmall,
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
                  const SizedBox(
                    height: Dimens.marginMedium,
                  ),
                  InputField(
                    title: "Email",
                    hint: "Email",
                    textEditingController: _emailController,
                  ),
                  const SizedBox(
                    height: Dimens.marginMedium,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Phone number",
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  const SizedBox(
                    height: Dimens.marginSmall,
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
                              Dimens.cornerRadiusRegular,
                            ),
                            color: theme.colorScheme.colorTextInverse,
                            border: Border.all(
                              color: theme.colorScheme.tertiary,
                              width: 0.5,
                            ),
                          ),
                          height: 45,
                          width: 100,
                          child: Center(
                            child: Text(
                              '${_selectedCountry.countryFlag}  ${_selectedCountry.dialCode}',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: Dimens.marginSmall,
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
                  const SizedBox(
                    height: Dimens.marginMedium,
                  ),
                  InputField(
                    title: "Password",
                    hint: "Password",
                    isPassword: true,
                    textEditingController: _passwordController,
                    onTextChanged: onPasswordChanged,
                  ),
                  const SizedBox(
                    height: Dimens.marginExtraSmall,
                  ),
                  PasswordRequirements(
                    isPasswordValid: _isPasswordValid,
                    isPasswordEightCharacters: _isPasswordEightCharacters,
                    hasPasswordOneLowercase: _hasPasswordOneLowercase,
                    hasPasswordOneUppercase: _hasPasswordOneUppercase,
                    hasPasswordOneNumber: _hasPasswordOneNumber,
                    hasPasswordOnSpacialChar: _hasPasswordOnSpacialChar,
                  ),
                  const SizedBox(
                    height: Dimens.marginSmall,
                  ),
                  InputField(
                    title: "Password Confirmation",
                    hint: "Password Confirmation",
                    isPassword: true,
                    textEditingController: _confirmPasswordController,
                  ),
                  const SizedBox(
                    height: Dimens.marginSmall,
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: Dimens.marginMedium,
              ),
              child: Column(
                children: [
                  Theme(
                    data: ThemeData(
                      unselectedWidgetColor: theme.colorScheme.colorTertiary,
                    ),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        "I have read and agree to the Privacy Policy",
                        style: theme.textTheme.bodySmall,
                      ),
                      dense: true,
                      value: _isCheckedPrivacyPolicy,
                      activeColor: theme.colorScheme.tertiary,
                      checkColor: theme.canvasColor,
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
                      unselectedWidgetColor: theme.colorScheme.colorTertiary,
                    ),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        "I have read and agree to the Terms and Conditions",
                        style: theme.textTheme.bodySmall,
                      ),
                      dense: true,
                      value: _isCheckedTermsAndConditions,
                      activeColor: theme.colorScheme.tertiary,
                      checkColor: theme.canvasColor,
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
            const SizedBox(
              height: Dimens.marginMedium,
            ),
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: Dimens.marginLarge,
              ),
              child: Column(
                children: [
                  MaterialButton(
                    onPressed: () {
                      if (!_isLoading) _registerUser();
                    },
                    color: theme.colorScheme.colorBackgroundButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Dimens.cornerRadiusRegular,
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
                              backgroundColor: Theme.of(context).canvasColor,
                              strokeWidth: 3,
                              color: Theme.of(context).primaryColor,
                            ),
                          )
                        : Text(
                            "Create Account",
                            style: theme.textTheme.titleSmall,
                          ),
                  ),
                  const SizedBox(
                    height: Dimens.marginRegular,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(
                        width: Dimens.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Get.to(() => const LoginPage());
                        },
                        child: Text(
                          "Log in",
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: Dimens.marginLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
          ],
          ),
        ),
      ),
    );
  }

  Future<void> _registerUser() async {
    var firstname = _firstNameController.text.trim();
    var lastname = _lastNameController.text.trim();
    var email = _emailController.text.trim();
    var phone = _phoneNumberController.text.trim();
    var password = _passwordController.text.trim();
    var confirmPassword = _confirmPasswordController.text.trim();

    if (_validateInput(firstname, lastname, email, phone, password, confirmPassword)) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final http.Response response;
    try {
      response = await AuthRepository().registerUser(
        name: "$firstname $lastname",
        email: email,
        password: password,
        passwordConfirmation: confirmPassword,
        phone: "${_selectedCountry.dialCode}$phone",
      );
    } catch (error) {
      if (mounted) {
        setState(() => _isLoading = false);
        context.showError(error);
      }
      return;
    }

    setState(() {
      _isLoading = false;
    });

    if (response.statusCode == 200) {
      if (context.mounted) {
        _showSuccessDialog(context);
      }
    } else {
      setState(() {
        _isLoading = false;
      });
      _showError("Error", response.getErrorMessage());
    }
  }

  bool _validateInput(String firstname, String lastname, String email, String phone, String password, String confirmPassword) {
    if (firstname.isEmpty) {
      _showError("First name required", "Enter your first name");
      return true;
    } else if (lastname.isEmpty) {
      _showError("Last name required", "Enter your last name");
      return true;
    } else if (email.isEmpty) {
      _showError("Email required", "Enter your email address");
      return true;
    } else if (phone.isEmpty) {
      _showError("Phone number required", "Enter your phone number");
      return true;
    } else if (password.isEmpty) {
      _showError("Password required", "Enter password");
      return true;
    } else if (password.length < 8) {
      _showError("Password required", "Password must be at least 8 characters");
      return true;
    } else if (!_isPasswordValid) {
      _showError("Valid password required", "Please enter a valid password");
      return true;
    } else if (confirmPassword.isEmpty) {
      _showError("Password confirmation required", "Confirm your password");
      return true;
    } else if (password != confirmPassword) {
      _showError("Password Mismatched", "Confirmation password does not match with password");
      return true;
    } else if (!_isCheckedPrivacyPolicy) {
      _showError("Attention required", "You have to accept our privacy policy");
      return true;
    } else if (!_isCheckedTermsAndConditions) {
      _showError("Attention required", "You have to accept our terms & conditions");
      return true;
    }
    return false;
  }

  void _showError(String title, String message) {
    context.showSnackBar(title: title, message: message);
  }

  void prepareCountryPicker() {
    _countryList.add(Country(name: "United States", countryCode: "US", dialCode: "+1", countryFlag: "🇺🇸"));
    _countryList.add(Country(name: "Australia", countryCode: "AU", dialCode: "+61", countryFlag: "🇦🇺"));
    _countryList.add(Country(name: "Bangladesh", countryCode: "BD", dialCode: "+880", countryFlag: "🇧🇩"));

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

  void showPrivacyPolicyDialog(BuildContext context, bool isPrivacyPolicy) async {
    try {
      final privacyPolicyContent =
          await rootBundle.loadString(isPrivacyPolicy ? getPrivacyPolicyFilename() : getTermsAndConditionsFilename());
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
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimens.marginMedium,
                  vertical: Dimens.marginExtraSmall,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(
                    Dimens.cornerRadiusRegular,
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
                              "body": CommonTextStyle.htmlBodyMedium.copyWith(
                                color: Theme.of(context).colorScheme.colorTextBody,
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
                          color: Theme.of(context).cardColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              Dimens.cornerRadiusRegular,
                            ),
                            side: BorderSide(
                              color: Theme.of(context).colorScheme.colorBackgroundDisabled,
                              width: 0.5,
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            "Decline",
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.colorTextDisabled,
                                ),
                          ),
                        ),
                        const SizedBox(
                          width: Dimens.marginExtraSmall,
                        ),
                        MaterialButton(
                          elevation: 0,
                          hoverElevation: 0,
                          focusElevation: 0,
                          highlightElevation: 0,
                          minWidth: 100,
                          height: 40,
                          color: Theme.of(context).colorScheme.colorTertiary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              Dimens.cornerRadiusRegular,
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
                            style: CommonTextStyle.bodyMedium.copyWith(
                              color: Theme.of(context).colorScheme.colorTextInverse,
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
    } catch (error, stackTrace) {
      await reportError(error, stackTrace, reason: 'policy dialog');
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
            padding: const EdgeInsets.symmetric(
              horizontal: Dimens.marginMedium,
              vertical: Dimens.marginMedium,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(
                Dimens.cornerRadiusRegular,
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
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(
                    height: Dimens.marginSmall,
                  ),
                  ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: _countryList.map((Country country) {
                      return ListTile(
                        leading: Text(
                          country.countryFlag,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${country.name} (${country.countryCode})",
                                style: Theme.of(context).textTheme.bodyMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: Dimens.marginExtraSmall),
                            Text(
                              country.dialCode,
                              style: Theme.of(context).textTheme.bodyMedium,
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

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              Dimens.cornerRadiusRegular,
            ),
          ),
          backgroundColor: Theme.of(context).colorScheme.colorBackgroundSuccess,
          child: Padding(
            padding: const EdgeInsets.all(
              Dimens.marginRegular,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: Theme.of(context).colorScheme.colorSuccess,
                  size: 50,
                ),
                const SizedBox(height: Dimens.marginRegular),
                Text(
                  'Account registered successfully. An email has been sent to verify your account. Please follow up the email to continue.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: Dimens.marginLarge),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  color: Theme.of(context).colorScheme.colorBackgroundButton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  elevation: 1,
                  minWidth: 150,
                  height: 50,
                  child: Text(
                    "Close",
                    style: Theme.of(context).textTheme.bodyMedium,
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
