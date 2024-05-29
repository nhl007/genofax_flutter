import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/profile/phone_verification_page.dart';
import 'package:genofax_flutter/widgets/input_field_with_title.dart';
import 'package:get/get.dart';

import '../../controller/auth_controller.dart';
import '../../model/country.dart';
import '../../my_theme.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';
import '../../widgets/input_field.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  bool _isLoading = false;
  static const List<String> choices = <String>[Constants.delete];

  var authController = Get.put(AuthController());

  //controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _newPhoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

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
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Profile",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: 24,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: GetX<AuthController>(
        builder: (controller) {
          _nameController.text = authController.userName;
          _emailController.text = authController.userEmail;
          _phoneController.text = authController.userPhone;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginRegular,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                _headingCard("Profile Information"),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                _profileUpdateSection(),
                SizedBox(
                  height: MyTheme.marginLarge,
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                _headingCard("Change Password"),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                _passwordChangeSection(),
                SizedBox(
                  height: MyTheme.marginLarge,
                ),
                SizedBox(
                  height: MyTheme.marginRegular,
                ),
                MaterialButton(
                  onPressed: () {
                    showDeleteDialog();
                  },
                  color: MyTheme.colorError,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      MyTheme.cornerRadiusRegular,
                    ),
                  ),
                  elevation: 1,
                  minWidth: double.infinity,
                  height: 40,
                  child: Text(
                    "Delete Account",
                    style: textStyleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: MyTheme.white,
                    ),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginExtraLarge,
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
      _showSnackBar(title: "Phone number required", message: "Please enter valid phone number");
    } else {
      setState(() {
        _isLoading = true;
      });
      var phoneNumber =
          authController.userPhone.isEmpty ? "${_selectedCountry.dialCode}$phone" : authController.userPhone;
      var response = await AuthRepository().updateUserProfile(name: name, phone: phoneNumber);
      if (response.statusCode == 200) {
        _showSnackBar(
          title: "Success",
          message: "Profile updated successfully",
          isSuccess: true,
        );
        authController.fetchUserProfile();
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

  void choiceAction(String choice) {
    if (choice == Constants.delete) {
      showDeleteDialog();
    }
  }

  Future showDeleteDialog() => showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            "Delete Account",
            style: textStyleTitle,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Once your account is deleted, all of its resources and data will be permanently deleted. Please enter your password to confirm you would like to permanently delete your account.",
                style: textStyleRegular,
              ),
              SizedBox(
                height: MyTheme.marginMedium,
              ),
              InputFieldWithTitle(
                hint: 'Enter your password',
                isPassword: true,
                isEnabled: true,
                textEditingController: _passwordController,
              )
            ],
          ),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Cancel".toUpperCase(),
                  style: textStyleRegular,
                )),
            TextButton(
              onPressed: () {
                deleteUserAccount();
              },
              child: Text(
                "Delete".toUpperCase(),
                style: textStyleRegular.copyWith(color: MyTheme.colorDanger),
              ),
            ),
          ],
        ),
      );

  void prepareCountryPicker() {
    _countryList.add(Country(name: "United States", countryCode: "US", dialCode: "+1", countryFlag: "🇺🇸"));
    _countryList.add(Country(name: "Australia", countryCode: "AU", dialCode: "+61", countryFlag: "🇦🇺"));
    _countryList.add(Country(name: "Bangladesh", countryCode: "BD", dialCode: "+880", countryFlag: "🇧🇩"));

    _selectedCountry = _countryList.first;
  }

  void _showCountryPickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: MyTheme.marginSmall,
            vertical: MyTheme.marginExtraLarge,
          ),
          title: Text(
            "Select a Country",
            style: textStyleLarge,
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.7,
            child: SingleChildScrollView(
              child: ListBody(
                children: _countryList.map((Country country) {
                  return ListTile(
                    leading: Text(
                      country.countryFlag,
                      style: textStyleExtraLarge,
                    ), // Display country flag emoji
                    title: Row(
                      children: [
                        Text(
                          "${country.name} (${country.countryCode})",
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorTextDark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          country.dialCode,
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorTextDark,
                          ),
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
      _showSnackBar(title: "Password required", message: "Please enter your password");
    } else {
      Navigator.pop(context);
      setState(() {
        _isLoading = true;
      });
      var response = await AuthRepository().deleteUserAccount(password: password);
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
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Text(
          title,
          style: textStyleRegular.copyWith(
            fontWeight: FontWeight.bold,
          ),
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
          height: MyTheme.marginRegular,
        ),
        InputField(
          title: "Email",
          hint: "Enter your email address",
          textEditingController: _emailController,
          isEnabled: false,
          widget: authController.isEmailVerified
              ? Image.asset(
                  "assets/icons/ic_check_badge.png",
                  height: 24,
                  width: 24,
                  color: MyTheme.colorPrimary,
                )
              : null,
        ),
        SizedBox(
          height: MyTheme.marginRegular,
        ),
        Visibility(
          visible: authController.userPhone.isNotEmpty,
          child: InputField(
            title: "Phone",
            hint: "Enter your phone number",
            isEnabled: false,
            textEditingController: _phoneController,
            widget: authController.isPhoneVerified
                ? Image.asset(
                    "assets/icons/ic_check_badge.png",
                    height: 24,
                    width: 24,
                    color: MyTheme.colorPrimary,
                  )
                : GestureDetector(
                    onTap: () {
                      _requestOTP();
                    },
                    child: Text(
                      "Verify ",
                      style: textStyleSmall.copyWith(
                        color: MyTheme.colorSafe,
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
              style: textStyleRegular.copyWith(
                color: MyTheme.colorTextDark,
              ),
            ),
          ),
        ),
        Visibility(
          visible: authController.userPhone.isEmpty,
          child: SizedBox(
            height: MyTheme.marginRegular,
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
                      color: MyTheme.colorLightGray.withOpacity(.8),
                    ),
                    color: MyTheme.colorItemBackground,
                  ),
                  height: 45,
                  width: 100,
                  child: Center(
                    child: Text(
                      '${_selectedCountry.countryFlag}  ${_selectedCountry.dialCode}',
                      style: textStyleRegular.copyWith(
                        color: MyTheme.colorTextDark,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: MyTheme.marginRegular,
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
          height: MyTheme.marginRegular,
        ),
        MaterialButton(
          onPressed: () {
            if (!_isLoading) _updateUserProfile();
          },
          color: MyTheme.colorMenuBackground,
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
                    backgroundColor: MyTheme.colorMenuBackground,
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                )
              : Text(
                  "Save",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: MyTheme.white,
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
          title: "Current Password",
          hint: "Current Password",
          isPassword: true,
        ),
        SizedBox(
          height: MyTheme.marginRegular,
        ),
        InputField(
          title: "New Password",
          hint: "New Password",
          isPassword: true,
        ),
        SizedBox(
          height: MyTheme.marginRegular,
        ),
        InputField(
          title: "Password Confirmation",
          hint: "Password Confirmation",
          isPassword: true,
        ),
        SizedBox(
          height: MyTheme.marginRegular,
        ),
        MaterialButton(
          onPressed: () {
            if (!_isLoading) _updateUserProfile();
          },
          color: MyTheme.colorMenuBackground,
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
                    backgroundColor: MyTheme.colorMenuBackground,
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                )
              : Text(
                  "Change Password",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: MyTheme.white,
                  ),
                ),
        ),
        SizedBox(
          height: MyTheme.marginLarge,
        ),
        SizedBox(
          height: MyTheme.marginRegular,
        ),
      ],
    );
  }
}
