import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/repository/others_repository.dart';
import 'package:genofax_flutter/widgets/input_field.dart';
import 'package:get/get.dart';

import '../../theme/style.dart';
import '../../widgets/custom_card.dart';

class ContactUsPage extends StatefulWidget {
  const ContactUsPage({super.key});

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Contact Us",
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
      ),
      body: Container(
        height: double.infinity,
        margin: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              _headerCard(),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              _contactUsForm(),
              SizedBox(
                height: ThemeColors.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Reach Out to Genofax® Support",
            style: textStyleRegular.copyWith(
              fontWeight: FontWeight.w700,
              color: ThemeColors.colorMenuBackground,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "We’re committed to delivering outstanding service and support. If you have questions, feedback, or need a helping hand, we’re always here to assist you.",
            style: textStyleSmall,
          ),
        ],
      ),
    );
  }

  Widget _contactUsForm() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "If you got any questions \nPlease do not hesitate to send us a message.",
            style: textStyleSmall.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          InputField(
            hint: "Name",
            textEditingController: _nameController,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          InputField(
            hint: "Your Email",
            textEditingController: _emailController,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          InputField(
            hint: "Subject",
            textEditingController: _subjectController,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          InputField(
            hint: "Message",
            textEditingController: _messageController,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: Center(
              child: MaterialButton(
                onPressed: () {
                  if (!_isLoading) {
                    _sendMessage();
                  }
                },
                color: ThemeColors.colorMenuBackground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                ),
                minWidth: 150,
                height: 40,
                elevation: ThemeColors.cardElevationRegular,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        "Send Message",
                        style: textStyleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ThemeColors.white,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() async {
    var name = _nameController.text.toString();
    var email = _emailController.text.toString();
    var subject = _subjectController.text.toString();
    var message = _messageController.text.toString();

    if (name.isEmpty) {
      _showSnackBar(title: "Name required", message: "Enter your name");
    } else if (email.isEmpty) {
      _showSnackBar(title: "Email required", message: "Enter your email address");
    } else if (subject.isEmpty) {
      _showSnackBar(title: "Subject required", message: "Enter subject");
    } else if (message.isEmpty) {
      _showSnackBar(title: "Message text required", message: "Enter your message");
    } else {
      setState(() {
        _isLoading = true;
      });
      var response = await OthersRepository().sendMessage(
        name: name,
        email: email,
        subject: subject,
        message: message,
      );
      if (response.statusCode == 200) {
        setState(() {
          _isLoading = false;
        });
        if (context.mounted) {
          _showSuccessDialog(context);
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

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
          ),
          backgroundColor: ThemeColors.colorDialogBackground,
          child: Padding(
            padding: EdgeInsets.all(
              ThemeColors.marginRegular,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: ThemeColors.colorSuccess,
                  size: 50,
                ),
                SizedBox(height: ThemeColors.marginRegular),
                Text(
                  "Your message has been successfully sent. Please follow up the email to continue.",
                  textAlign: TextAlign.center,
                  style: textStyleSmall,
                ),
                SizedBox(height: ThemeColors.marginLarge),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  color: ThemeColors.colorButtonBackground,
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
