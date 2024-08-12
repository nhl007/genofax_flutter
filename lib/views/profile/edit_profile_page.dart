import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/profile/phone_verification_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/input_field_with_icon.dart';
import 'package:get/get.dart';

import '../../controller/auth_controller.dart';
import '../../model/country.dart';
import '../../theme/style.dart';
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
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Profile",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
        ),
        actionsIconTheme: IconThemeData(
          color: ThemeColors.colorSecondary,
        ),
        actions: <Widget>[
          PopupMenuButton<String>(
            surfaceTintColor: ThemeColors.colorBackground,
            color: ThemeColors.colorBackground,
            padding: EdgeInsets.zero,
            onSelected: choiceAction,
            itemBuilder: (BuildContext context) {
              return choices.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(
                    choice,
                    style: textStyleSmall,
                  ),
                );
              }).toList();
            },
          )
        ],
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: GetX<AuthController>(
        builder: (controller) {
          _nameController.text = authController.userName;
          _emailController.text = authController.userEmail;
          _phoneController.text = authController.userPhone;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: ThemeColors.marginRegular,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                _headingCard("Profile Information"),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                _profileUpdateSection(),
                SizedBox(
                  height: ThemeColors.marginLarge,
                ),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                _headingCard("Change Password"),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                _passwordChangeSection(),
                SizedBox(
                  height: ThemeColors.marginLarge,
                ),
                SizedBox(
                  height: ThemeColors.marginExtraLarge,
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
      _showSnackBar(title: "Name required", message: "Please enter your name");
    } else if (authController.userPhone.isEmpty && phone.length < 4) {
      _showSnackBar(
          title: "Phone number required",
          message: "Please enter valid phone number");
    } else {
      setState(() {
        _isLoading = true;
      });
      var phoneNumber = authController.userPhone.isEmpty
          ? "${_selectedCountry.dialCode}$phone"
          : authController.userPhone;
      var response = await AuthRepository()
          .updateUserProfile(name: name, phone: phoneNumber);
      if (response.statusCode == 200) {
        setState(() {
          authController.fetchUserProfile();
          _showSnackBar(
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

  void _requestOTP() async {
    setState(() {
      _isLoading = true;
    });
    var response = await AuthRepository().requestOTP();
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
      _showSnackBar(title: "Error", message: message);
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
              Icons.check_circle,
              color: Colors.green,
            )
          : const Icon(
              Icons.warning_amber,
              color: Colors.red,
            ),
    );
  }

  void choiceAction(String choice) {
    if (choice == Constants.delete) {
      showDeleteDialog();
    }
  }

  Future showDeleteDialog() => showDialog(
        context: context,
        builder: (context) => AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          content: Container(
            padding: EdgeInsets.symmetric(
              horizontal: ThemeColors.marginMedium,
              vertical: ThemeColors.marginExtraSmall,
            ),
            decoration: BoxDecoration(
              color: ThemeColors.colorBackground,
              borderRadius: BorderRadius.circular(
                ThemeColors.cornerRadiusRegular,
              ),
            ),
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: ThemeColors.marginExtraSmall,
                ),
                Text(
                  "Delete Account",
                  style: textStyleRegular.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                Text(
                  "Once your account is deleted, all of its resources and data will be permanently deleted. Please enter your password to confirm you would like to permanently delete your account.",
                  style: textStyleSmall,
                ),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                InputField(
                  hint: 'Enter your password',
                  isPassword: true,
                  isEnabled: true,
                  textEditingController: _passwordController,
                ),
                SizedBox(
                  height: ThemeColors.marginRegular,
                ),
                SizedBox(
                  height: ThemeColors.marginRegular,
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
                      color: ThemeColors.colorBackground,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          ThemeColors.cornerRadiusRegular,
                        ),
                        side: BorderSide(
                          color: ThemeColors.colorDisabledBackground,
                          width: 0.5,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Cancel",
                        style: textStyleSmall.copyWith(
                          color: ThemeColors.colorItemDisabled,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: ThemeColors.marginExtraSmall,
                    ),
                    MaterialButton(
                      elevation: 0,
                      hoverElevation: 0,
                      focusElevation: 0,
                      highlightElevation: 0,
                      minWidth: 100,
                      height: 40,
                      color: ThemeColors.colorDanger,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          ThemeColors.cornerRadiusRegular,
                        ),
                      ),
                      onPressed: () {
                        deleteUserAccount();
                      },
                      child: Text(
                        "Delete",
                        style: textStyleSmall.copyWith(
                          color: ThemeColors.white,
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

  void _showCountryPickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          content: Container(
            padding: EdgeInsets.symmetric(
              horizontal: ThemeColors.marginMedium,
              vertical: ThemeColors.marginMedium,
            ),
            decoration: BoxDecoration(
              color: ThemeColors.colorBackground,
              borderRadius: BorderRadius.circular(
                ThemeColors.cornerRadiusRegular,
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
                    height: ThemeColors.marginSmall,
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

  Future<void> deleteUserAccount() async {
    var password = _passwordController.text.toString();
    if (password == "") {
      _showSnackBar(
          title: "Password required", message: "Please enter your password");
    } else {
      Navigator.pop(context);
      setState(() {
        _isLoading = true;
      });
      var response =
          await AuthRepository().deleteUserAccount(password: password);
      if (response.statusCode == 200) {
        _showSnackBar(
          title: "Success",
          message:
              "We have received your request to delete your account. We will send you an email with a deletion link.",
          isSuccess: true,
        );
        if (context.mounted) {
          Navigator.pop(context);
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

  _headingCard(String title) {
    return CustomCard(
      child: Text(
        title,
        style: textStyleRegular.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  _profileUpdateSection() {
    return Column(
      children: [
        InputField(
          title: "Name",
          hint: "Enter your name",
          textEditingController: _nameController,
        ),
        SizedBox(
          height: ThemeColors.marginRegular,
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
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ThemeColors.colorSuccess,
                      ),
                    ),
                    SizedBox(
                      width: ThemeColors.marginExtraSmall,
                    ),
                    Icon(
                      Icons.check_circle,
                      size: 18,
                      color: ThemeColors.colorSuccess,
                    )
                  ],
                )
              : null,
        ),
        SizedBox(
          height: ThemeColors.marginRegular,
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
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ThemeColors.colorSuccess,
                  ),
                ),
                SizedBox(
                  width: ThemeColors.marginExtraSmall,
                ),
                Icon(
                  Icons.check_circle,
                  size: 18,
                  color: ThemeColors.colorSuccess,
                )
              ],
            )
                : GestureDetector(
                    onTap: () {
                      _requestOTP();
                    },
                    child: Text(
                      "Verify",
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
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
              style: textStyleSmall,
            ),
          ),
        ),
        Visibility(
          visible: authController.userPhone.isEmpty,
          child: SizedBox(
            height: ThemeColors.marginExtraSmall,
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
                      color: ThemeColors.colorSecondary,
                      width: 0.5,
                    ),
                    color: ThemeColors.white,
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
                width: ThemeColors.marginSmall,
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
        SizedBox(
          height: ThemeColors.marginRegular,
        ),
        MaterialButton(
          onPressed: () {
            if (!_isLoading) _updateUserProfile();
          },
          color: ThemeColors.colorMenuBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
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
                    backgroundColor: ThemeColors.colorMenuBackground,
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                )
              : Text(
                  "Save",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ThemeColors.white,
                  ),
                ),
        )
      ],
    );
  }

  _passwordChangeSection() {
    return Column(
      children: [
        InputField(
          textEditingController: _currentPasswordController,
          title: "Current Password",
          hint: "Current Password",
          isPassword: true,
        ),
        SizedBox(
          height: ThemeColors.marginRegular,
        ),
        InputField(
          textEditingController: _newPasswordController,
          title: "New Password",
          hint: "New Password",
          isPassword: true,
        ),
        SizedBox(
          height: ThemeColors.marginRegular,
        ),
        InputField(
          textEditingController: _confirmPasswordController,
          title: "Password Confirmation",
          hint: "Password Confirmation",
          isPassword: true,
        ),
        SizedBox(
          height: ThemeColors.marginRegular,
        ),
        MaterialButton(
          onPressed: () {
            if (!_isPasswordUpdating) _updatePassword();
          },
          color: ThemeColors.colorMenuBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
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
                    backgroundColor: ThemeColors.colorMenuBackground,
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                )
              : Text(
                  "Change Password",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ThemeColors.white,
                  ),
                ),
        ),
        SizedBox(
          height: ThemeColors.marginLarge,
        ),
        SizedBox(
          height: ThemeColors.marginRegular,
        ),
      ],
    );
  }

  Future<void> _updatePassword() async {
    var currentPassword = _currentPasswordController.text.toString();
    var newPassword = _newPasswordController.text.toString();
    var confirmPassword = _confirmPasswordController.text.toString();
    if (currentPassword.isEmpty) {
      _showSnackBar(
          title: "Current Password required",
          message: "Enter your current password");
    } else if (currentPassword.length < 7) {
      _showSnackBar(
          title: "Current Password required",
          message: "Current password must be at least 8 characters");
    } else if (newPassword.isEmpty) {
      _showSnackBar(
          title: "New Password required", message: "Enter new password");
    } else if (newPassword.length < 7) {
      _showSnackBar(
          title: "New Password required",
          message: "New password must be at least 8 characters");
    } else if (confirmPassword.isEmpty) {
      _showSnackBar(
          title: "Password confirmation required",
          message: "Confirm your password");
    } else if (newPassword != confirmPassword) {
      _showSnackBar(
          title: "Password Mismatched",
          message: "Confirmation password does not match with new password");
    } else {
      setState(() {
        _isPasswordUpdating = true;
      });
      var response = await AuthRepository().updatePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        passwordConfirmation: confirmPassword,
      );
      if (response.statusCode == 200) {
        _showSnackBar(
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
}
