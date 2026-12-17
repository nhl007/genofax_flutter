import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/views/profile/phone_verification_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/input_field_with_icon.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../controller/auth_controller.dart';
import '../../model/country.dart';
import '../../theme/dimens.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';
import '../../widgets/input_field.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  static const List<String> choices = <String>[Constants.delete];

  bool _isLoading = false;
  bool _isPasswordUpdating = false;

  var authController = Get.put(AuthController());

  //controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _newPhoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // for password fields
  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final _countryList = <Country>[];
  late Country _selectedCountry;

  @override
  void initState() {
    super.initState();
    prepareCountryPicker();
    authController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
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
        actionsIconTheme: IconThemeData(
          color: theme.colorScheme.colorTertiary,
        ),
        actions: <Widget>[
          PopupMenuButton<String>(
            surfaceTintColor: theme.colorScheme.colorBackgroundSecondary,
            color: theme.colorScheme.colorBackgroundSecondary,
            padding: EdgeInsets.zero,
            onSelected: choiceAction,
            itemBuilder: (BuildContext context) {
              return choices.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(
                    choice,
                    style: theme.textTheme.bodyMedium,
                  ),
                );
              }).toList();
            },
          )
        ],
      ),
      body: GetX<AuthController>(
        builder: (controller) {
          _nameController.text = authController.userName;
          _emailController.text = authController.userEmail;
          _phoneController.text = authController.userPhone;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: Dimens.marginRegular,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                _headingCard("Profile Information"),
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                _profileUpdateSection(),
                const SizedBox(
                  height: Dimens.marginLarge,
                ),
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                _headingCard("Change Password"),
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                _passwordChangeSection(),
                const SizedBox(
                  height: Dimens.marginLarge,
                ),
                const SizedBox(
                  height: Dimens.marginExtraLarge,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _updateUserProfile() async {
    var name = _nameController.text.toString();
    var phone = _newPhoneController.text.toString();
    if (name == "") {
      context.showSnackBar(title: "Name required", message: "Please enter your name");
    } else if (authController.userPhone.isEmpty && phone.length < 4) {
      context.showSnackBar(title: "Phone number required", message: "Please enter valid phone number");
    } else {
      setState(() {
        _isLoading = true;
      });
      var phoneNumber = authController.userPhone.isEmpty ? "${_selectedCountry.dialCode}$phone" : authController.userPhone;
      final http.Response response;
      try {
        response = await AuthRepository().updateUserProfile(name: name, phone: phoneNumber);
      } catch (error) {
        if (mounted) {
          setState(() => _isLoading = false);
          context.showError(error);
        }
        return;
      }
      if (response.statusCode == 200) {
        setState(() {
          authController.fetchUserProfile();
          context.showSnackBar(
            title: "Success",
            message: "Profile updated successfully",
            isSuccess: true,
          );
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
        context.showSnackBar(title: "Error", message: response.getErrorMessage());
      }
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
      setState(() {
        _isLoading = false;
      });
      Get.to(() => const PhoneVerificationPage());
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

  void choiceAction(String choice) {
    if (choice == Constants.delete) {
      _showDeleteDialog();
    }
  }

  void _showDeleteDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.zero,
        content: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginMedium,
            vertical: Dimens.marginExtraSmall,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.colorBackgroundSecondary,
            borderRadius: BorderRadius.circular(
              Dimens.cornerRadiusRegular,
            ),
          ),
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                height: Dimens.marginExtraSmall,
              ),
              Text(
                "Delete Account",
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              Text(
                "Once your account is deleted, all of its resources and data will be permanently deleted. Please enter your password to confirm you would like to permanently delete your account.",
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              InputField(
                hint: 'Enter your password',
                isPassword: true,
                isEnabled: true,
                textEditingController: _passwordController,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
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
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Dimens.cornerRadiusRegular,
                      ),
                      side: BorderSide(
                        color: theme.colorScheme.colorTextDisabled,
                        width: 0.5,
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: CommonTextStyle.bodySmall.copyWith(
                        color: theme.colorScheme.colorTextDisabled,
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
                    color: theme.colorScheme.colorWarning,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Dimens.cornerRadiusRegular,
                      ),
                    ),
                    onPressed: () {
                      deleteUserAccount();
                    },
                    child: Text(
                      "Delete",
                      style: CommonTextStyle.bodyMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void prepareCountryPicker() {
    _countryList.add(Country(name: "United States", countryCode: "US", dialCode: "+1", countryFlag: "🇺🇸"));
    _countryList.add(Country(name: "Australia", countryCode: "AU", dialCode: "+61", countryFlag: "🇦🇺"));
    _countryList.add(Country(name: "Bangladesh", countryCode: "BD", dialCode: "+880", countryFlag: "🇧🇩"));

    _selectedCountry = _countryList.first;
  }

  void _showCountryPickerDialog(BuildContext context) {
    final theme = Theme.of(context);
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
              color: theme.colorScheme.colorBackgroundSecondary,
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
                    style: theme.textTheme.titleMedium,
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
                          style: theme.textTheme.bodyMedium,
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${country.name} (${country.countryCode})",
                                style: theme.textTheme.bodyMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: Dimens.marginExtraSmall),
                            Text(
                              country.dialCode,
                              style: theme.textTheme.bodyMedium,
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

  Future<void> deleteUserAccount() async {
    var password = _passwordController.text.toString();
    if (password == "") {
      context.showSnackBar(title: "Password required", message: "Please enter your password");
    } else {
      Navigator.pop(context);
      setState(() {
        _isLoading = true;
      });
      final http.Response response;
      try {
        response = await AuthRepository().deleteUserAccount(password: password);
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
          message: "We have received your request to delete your account. We will send you an email with a deletion link.",
          isSuccess: true,
        );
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
  }

  _headingCard(String title) {
    return CustomCard(
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }

  _profileUpdateSection() {
    final theme = Theme.of(context);
    return Column(
      children: [
        InputField(
          title: "Name",
          hint: "Enter your name",
          textEditingController: _nameController,
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
        InputFieldWithIcon(
          title: "Email",
          hint: "Enter your email address",
          textEditingController: _emailController,
          isEnabled: false,
          widget: authController.isEmailVerified
              ? Row(
                  children: [
                    Text(
                      "Verified",
                      style: CommonTextStyle.titleSmall.copyWith(
                        color: theme.colorScheme.colorSuccess,
                      ),
                    ),
                    const SizedBox(
                      width: Dimens.marginExtraSmall,
                    ),
                    Icon(
                      Icons.check_circle,
                      size: 18,
                      color: theme.colorScheme.colorSuccess,
                    )
                  ],
                )
              : null,
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
        Visibility(
          visible: authController.userPhone.isNotEmpty,
          child: InputFieldWithIcon(
            title: "Phone",
            hint: "Enter your phone number",
            isEnabled: false,
            textEditingController: _phoneController,
            widget: authController.isPhoneVerified
                ? Row(
                    children: [
                      Text(
                        "Verified",
                        style: CommonTextStyle.titleSmall.copyWith(
                          color: theme.colorScheme.colorSuccess,
                        ),
                      ),
                      const SizedBox(
                        width: Dimens.marginExtraSmall,
                      ),
                      Icon(
                        Icons.check_circle,
                        size: 18,
                        color: theme.colorScheme.colorSuccess,
                      )
                    ],
                  )
                : GestureDetector(
                    onTap: () {
                      _requestOTP();
                    },
                    child: Text(
                      "Verify",
                      style: CommonTextStyle.titleSmall.copyWith(
                        color: theme.colorScheme.colorTextBody,
                      ),
                    ),
                  ),
          ),
        ),
        Visibility(
          visible: authController.userPhone.isEmpty,
          child: SizedBox(
            width: double.infinity,
            child: Text(
              "Phone number",
              style: theme.textTheme.titleSmall,
            ),
          ),
        ),
        Visibility(
          visible: authController.userPhone.isEmpty,
          child: const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
        ),
        Visibility(
          visible: authController.userPhone.isEmpty,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  _showCountryPickerDialog(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: theme.colorScheme.colorTertiary,
                      width: 0.5,
                    ),
                    color: theme.colorScheme.colorTextInverse,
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
                  textEditingController: _newPhoneController,
                  isPassword: false,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
        MaterialButton(
          onPressed: () {
            if (!_isLoading) _updateUserProfile();
          },
          color: theme.colorScheme.colorPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              Dimens.cornerRadiusRegular,
            ),
          ),
          elevation: 0,
          hoverElevation: 0,
          focusElevation: 0,
          highlightElevation: 0,
          minWidth: 150,
          height: 50,
          child: _isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    backgroundColor: theme.colorScheme.tertiary,
                    strokeWidth: 3,
                  ),
                )
              : Text(
                  "Save",
                  style: CommonTextStyle.titleSmall.copyWith(
                    color: theme.colorScheme.colorTextInverse,
                  ),
                ),
        )
      ],
    );
  }

  _passwordChangeSection() {
    final theme = Theme.of(context);
    return Column(
      children: [
        InputField(
          textEditingController: _currentPasswordController,
          title: "Current Password",
          hint: "Current Password",
          isPassword: true,
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
        InputField(
          textEditingController: _newPasswordController,
          title: "New Password",
          hint: "New Password",
          isPassword: true,
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
        InputField(
          textEditingController: _confirmPasswordController,
          title: "Password Confirmation",
          hint: "Password Confirmation",
          isPassword: true,
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
        MaterialButton(
          onPressed: () {
            if (!_isPasswordUpdating) _updatePassword();
          },
          color: theme.colorScheme.colorPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              Dimens.cornerRadiusRegular,
            ),
          ),
          elevation: 1,
          minWidth: 150,
          height: 50,
          child: _isPasswordUpdating
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    backgroundColor: theme.colorScheme.colorTertiary,
                    strokeWidth: 3,
                  ),
                )
              : Text(
                  "Change Password",
                  style: CommonTextStyle.titleSmall.copyWith(
                    color: theme.colorScheme.colorTextInverse,
                  ),
                ),
        ),
        const SizedBox(
          height: Dimens.marginLarge,
        ),
        const SizedBox(
          height: Dimens.marginRegular,
        ),
      ],
    );
  }

  Future<void> _updatePassword() async {
    var currentPassword = _currentPasswordController.text.toString();
    var newPassword = _newPasswordController.text.toString();
    var confirmPassword = _confirmPasswordController.text.toString();
    if (currentPassword.isEmpty) {
      context.showSnackBar(title: "Current Password required", message: "Enter your current password");
    } else if (currentPassword.length < 7) {
      context.showSnackBar(title: "Current Password required", message: "Current password must be at least 8 characters");
    } else if (newPassword.isEmpty) {
      context.showSnackBar(title: "New Password required", message: "Enter new password");
    } else if (newPassword.length < 7) {
      context.showSnackBar(title: "New Password required", message: "New password must be at least 8 characters");
    } else if (confirmPassword.isEmpty) {
      context.showSnackBar(title: "Password confirmation required", message: "Confirm your password");
    } else if (newPassword != confirmPassword) {
      context.showSnackBar(title: "Password Mismatched", message: "Confirmation password does not match with new password");
    } else {
      setState(() {
        _isPasswordUpdating = true;
      });
      final http.Response response;
      try {
        response = await AuthRepository().updatePassword(
          currentPassword: currentPassword,
          newPassword: newPassword,
          passwordConfirmation: confirmPassword,
        );
      } catch (error) {
        if (mounted) {
          setState(() => _isPasswordUpdating = false);
          context.showError(error);
        }
        return;
      }
      if (response.statusCode == 200) {
        context.showSnackBar(
          title: "Success",
          message: "Password changed successfully",
          isSuccess: true,
        );
        if (context.mounted) {
          Navigator.pop(context);
        }
      } else {
        setState(() {
          _isPasswordUpdating = false;
        });
        context.showSnackBar(title: "Error", message: response.getErrorMessage());
      }
    }
  }
}
