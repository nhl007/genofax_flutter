import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/widgets/input_field_with_title.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  bool _isLoading = true;
  static const List<String> choices = <String>[Constants.delete];

  //controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      appBar: AppBar(
        backgroundColor: MyTheme.colorPrimary,
        title: const Text("Update Profile"),
        actions: <Widget>[
          PopupMenuButton<String>(
            onSelected: choiceAction,
            itemBuilder: (BuildContext context) {
              return choices.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            Image.asset(
              "assets/icons/ic_user.png",
              height: 100,
              width: 100,
            ),
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            InputFieldWithTitle(
              title: "Name",
              hint: "Enter your name",
              textEditingController: _nameController,
              isPassword: false,
              isEnabled: true,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            InputFieldWithTitle(
              title: "Email",
              hint: "Enter your email address",
              textEditingController: _emailController,
              isPassword: false,
              isEnabled: false,
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            MaterialButton(
              onPressed: () {
                if (!_isLoading) _updateUserProfile();
              },
              color: _isLoading ? MyTheme.darkGrey : MyTheme.colorPrimary,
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
                      "Update Profile",
                      style: TextStyle(
                        color: MyTheme.white,
                        fontSize: MyTheme.textSizeRegular,
                      ),
                    ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _updateUserProfile() async {
    var name = _nameController.text.toString();
    if (name == "") {
      _showSnackBar(title: "Name required", message: "Please enter your name");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response = await AuthRepository().updateUserProfile(name: name);
      if (response.statusCode == 200) {
        _showSnackBar(
          title: "Success",
          message: "Profile updated successfully",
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

  void _loadUserProfile() async {
    var profile = await AuthRepository().getUserProfileRes();
    setState(() {
      _nameController.text = profile.user!.name!;
      _emailController.text = profile.user!.email!;
      _isLoading = false;
    });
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
                style: textStyleNormal,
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
                  style: textStyleNormal,
                )),
            TextButton(
              onPressed: () {
                deleteUserAccount();
              },
              child: Text(
                "Delete".toUpperCase(),
                style: textStyleNormal.copyWith(color: MyTheme.colorDanger),
              ),
            ),
          ],
        ),
      );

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
}
