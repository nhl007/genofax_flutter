import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:get/get.dart';

import '../../repository/auth_repository.dart';
import '../../widgets/input_field.dart';

class PasswordUpdatePage extends StatefulWidget {
  const PasswordUpdatePage({Key? key}) : super(key: key);

  @override
  State<PasswordUpdatePage> createState() => _PasswordUpdatePageState();
}

class _PasswordUpdatePageState extends State<PasswordUpdatePage> {
  bool _isLoading = false;

  //controllers
  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorPrimary,
        title: const Text(
          "Change Password",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            Icons.arrow_back,
            color: ThemeColors.white,
          ),
        ),
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: ThemeColors.marginRegular),
          child: Column(
            children: [
              SizedBox(
                height: ThemeColors.marginExtraLarge,
              ),
              InputField(
                title: "Current Password",
                hint: "Enter current password",
                textEditingController: _currentPasswordController,
                isPassword: true,
                isEnabled: true,
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              InputField(
                title: "New Password",
                hint: "Enter new password",
                textEditingController: _newPasswordController,
                isPassword: true,
                isEnabled: true,
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              InputField(
                title: "Password Confirmation",
                hint: "Password Confirmation",
                textEditingController: _confirmPasswordController,
                isPassword: true,
                isEnabled: true,
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              MaterialButton(
                onPressed: () {
                  if (!_isLoading) _updatePassword();
                },
                color: _isLoading ? ThemeColors.darkGrey : ThemeColors.colorPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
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
                        "Change Password",
                        style: TextStyle(
                          color: ThemeColors.white,
                          fontSize: ThemeColors.textSizeRegular,
                        ),
                      ),
              )
            ],
          )),
    );
  }

  Future<void> _updatePassword() async {
    var currentPassword = _currentPasswordController.text.toString();
    var newPassword = _newPasswordController.text.toString();
    var confirmPassword = _confirmPasswordController.text.toString();
    if (currentPassword.isEmpty) {
      _showSnackBar(title: "Current Password required", message: "Enter your current password");
    } else if (currentPassword.length < 7) {
      _showSnackBar(title: "Current Password required", message: "Current password must be at least 8 characters");
    } else if (newPassword.isEmpty) {
      _showSnackBar(title: "New Password required", message: "Enter new password");
    } else if (newPassword.length < 7) {
      _showSnackBar(title: "New Password required", message: "New password must be at least 8 characters");
    } else if (confirmPassword.isEmpty) {
      _showSnackBar(title: "Password confirmation required", message: "Confirm your password");
    } else if (newPassword != confirmPassword) {
      _showSnackBar(title: "Password Mismatched", message: "Confirmation password does not match with new password");
    } else {
      setState(() {
        _isLoading = true;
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
}
