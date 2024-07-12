import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

import '../../../repository/kit_repository.dart';
import '../../../widgets/input_field.dart';

class KitReportDownloadPage extends StatefulWidget {
  const KitReportDownloadPage({Key? key}) : super(key: key);

  @override
  State<KitReportDownloadPage> createState() => _KitReportDownloadPageState();
}

class _KitReportDownloadPageState extends State<KitReportDownloadPage> {
  bool _isLoading = false;
  final TextEditingController _emailInputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Report Download",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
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
      body: Container(
        height: double.infinity,
        margin: EdgeInsets.symmetric(
          horizontal: MyTheme.marginRegular,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Send My Reports",
                      style: textStyleRegular.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginMedium,
                    ),
                    InputField(
                      hint: "Your Email Address",
                      isPassword: false,
                      isEnabled: true,
                      textEditingController: _emailInputController,
                    ),
                    SizedBox(
                      height: MyTheme.marginMedium,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: MaterialButton(
                          onPressed: () {
                            if (!_isLoading) {
                              var email = _emailInputController.text.toString();
                              if (email == "") {
                                _showSnackBar(
                                    title: "Email required",
                                    message: "Please enter email address");
                              } else {
                                setState(() {
                                  _isLoading = true;
                                  _downloadReport(email);
                                });
                              }
                            }
                          },
                          color: MyTheme.colorMenuBackground,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              MyTheme.cornerRadiusRegular,
                            ),
                          ),
                          elevation: 1,
                          minWidth: 150,
                          child: _isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    backgroundColor:
                                        MyTheme.colorMenuBackground,
                                    strokeWidth: 3,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  "Send Report",
                                  style: textStyleSmall.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: MyTheme.white,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              CustomCard(
                child: Text(
                  "By choosing to make your Genofax® report public, you are actively deciding to expose your private health records and data and take full accountability for it. Our app ensures the protection of your personal data by storing it in a secure environment. Your personal information comprises your registration details, sample data, self-reported information, and any other form of personally identifiable information that falls under the Genofax® Privacy Policy.",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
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
          // Use your desired background color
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
                  "We are preparing your report. Will send the report to your email soon.",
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

  Future<void> _downloadReport(String email) async {
    var response = await KitRepository().downloadReport(email: email);
    if (response.statusCode == 200) {
      setState(() {
        _isLoading = false;
      });
      showSuccessDialog(context);
    } else {
      setState(() {
        _isLoading = false;
      });
      var responseBody = jsonDecode(response.body);
      var message = "";
      if (responseBody['message'] != null) {
        message = responseBody['message'].toString();
      } else {
        message = responseBody['data'].toString();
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
