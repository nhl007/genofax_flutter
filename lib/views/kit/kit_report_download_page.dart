import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/input_field_with_title.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';

import '../../repository/kit_repository.dart';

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
      backgroundColor: MyTheme.colorBackground,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/image_page_background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: MyTheme.marginRegular),
                  child: Container(
                    width: double.infinity,
                    height: 180,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            "assets/images/image_report_background.png"),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 10,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: MyTheme.colorAccent, shape: BoxShape.circle),
                      child: Padding(
                        padding: EdgeInsets.all(MyTheme.marginExtraSmall),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginRegular,
              ),
              child: Column(
                children: [
                  Text(
                    "Send My Reports",
                    style: textStyleHeadingSmall,
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraSmall,
                  ),
                  Container(
                    width: 80,
                    height: 3,
                    color: MyTheme.colorSecondary,
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraLarge,
                  ),
                  InputFieldWithTitle(
                    hint: "Your Email Address",
                    isPassword: false,
                    isEnabled: true,
                    textEditingController: _emailInputController,
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraLarge,
                  ),
                  MaterialButton(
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
                            "SEND MOST RECENT REPORT".toUpperCase(),
                            style: TextStyle(
                              color: MyTheme.white,
                              fontSize: MyTheme.textSizeSmall,
                            ),
                          ),
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraLarge,
                  ),
                  Text(
                    "By choosing to make your Genofax™ report public, you are actively deciding to expose your private health records and data and take full accountability for it. Our app ensures the protection of your personal data by storing it in a secure environment. Your personal information comprises your registration details, sample data, self-reported information, and any other form of personally identifiable information that falls under the Genofax™ Privacy Policy.",
                    style: textStyleNormal,
                    textAlign: TextAlign.justify,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _downloadReport(String email) async {
    var response = await KitRepository().downloadReport(email: email);
    if (response.statusCode == 200) {
      _showSnackBar(
        title: "Success",
        message: "Report will be sent to your entered email address",
        isSuccess: true,
      );
      Navigator.pop(context);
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
