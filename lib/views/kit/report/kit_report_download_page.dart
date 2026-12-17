
import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dark_colors.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Report Download",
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
      ),
      body: Container(
        height: double.infinity,
        margin: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Send My Reports",
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: Dimens.marginMedium,
                    ),
                    InputField(
                      hint: "Your Email Address",
                      isPassword: false,
                      isEnabled: true,
                      textEditingController: _emailInputController,
                    ),
                    const SizedBox(
                      height: Dimens.marginMedium,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: MaterialButton(
                          onPressed: () {
                            if (!_isLoading) {
                              var email = _emailInputController.text.toString();
                              if (email == "") {
                                context.showSnackBar(title: "Email required", message: "Please enter email address");
                              } else {
                                setState(() {
                                  _isLoading = true;
                                  _downloadReport(email);
                                });
                              }
                            }
                          },
                          color: theme.colorScheme.colorPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              Dimens.cornerRadiusRegular,
                            ),
                          ),
                          elevation: 1,
                          minWidth: 150,
                          child: _isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    backgroundColor: theme.colorScheme.colorBackgroundPrimary,
                                    strokeWidth: 3,
                                    color: theme.colorScheme.colorTextBody,
                                  ),
                                )
                              : Text(
                                  "Send Report",
                                  style: CommonTextStyle.titleSmall.copyWith(
                                    color: theme.colorScheme.colorTextInverse,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              CustomCard(
                child: Text(
                  "By choosing to make your Genofax® report public, you are actively deciding to expose your private health records and data and take full accountability for it. Our app ensures the protection of your personal data by storing it in a secure environment. Your personal information comprises your registration details, sample data, self-reported information, and any other form of personally identifiable information that falls under the Genofax® Privacy Policy.",
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showSuccessDialog(BuildContext context) {
    final theme = Theme.of(context);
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
          backgroundColor: theme.colorScheme.colorBackgroundSuccess,
          // Use your desired background color
          child: Padding(
            padding: const EdgeInsets.all(
              Dimens.marginRegular,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: theme.colorScheme.colorSuccess,
                  size: 50,
                ),
                const SizedBox(height: Dimens.marginRegular),
                Text(
                  "We are preparing your report. Will send the report to your email soon.",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: Dimens.marginLarge),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  color: theme.colorScheme.colorBackgroundButton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  elevation: 1,
                  minWidth: 150,
                  height: 50,
                  child: Text(
                    "Close",
                    style: CommonTextStyle.titleSmall.copyWith(
                      color: DarkColors.colorTextBody,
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
    try {
      final response = await KitRepository().downloadReport(email: email);
      if (!mounted) return;
      if (response.statusCode == 200) {
        showSuccessDialog(context);
      } else {
        context.showSnackBar(
          title: "Error",
          message: response.getErrorMessage(),
        );
      }
    } catch (error) {
      if (mounted) context.showError(error);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
