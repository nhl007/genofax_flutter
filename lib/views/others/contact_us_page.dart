import 'package:flutter/material.dart';
import 'package:genofax_flutter/repository/others_repository.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/input_field.dart';

import '../../theme/dimens.dart';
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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Contact Us",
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
              _headerCard(),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              _contactUsForm(),
              const SizedBox(
                height: Dimens.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerCard() {
    final textTheme = Theme.of(context).textTheme;
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Reach Out to Genofax® Support",
            style: textTheme.titleMedium,
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          Text(
            "We’re committed to delivering outstanding service and support. If you have questions, feedback, or need a helping hand, we’re always here to assist you.",
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _contactUsForm() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "If you got any questions \nPlease do not hesitate to send us a message.",
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          InputField(
            hint: "Name",
            textEditingController: _nameController,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          InputField(
            hint: "Your Email",
            textEditingController: _emailController,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          InputField(
            hint: "Subject",
            textEditingController: _subjectController,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          InputField(
            hint: "Message",
            textEditingController: _messageController,
          ),
          const SizedBox(
            height: Dimens.marginRegular,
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
                color: theme.colorScheme.colorPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    Dimens.cornerRadiusRegular,
                  ),
                ),
                minWidth: 150,
                height: 40,
                elevation: Dimens.cardElevationRegular,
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
                        "Send Message",
                        style: CommonTextStyle.titleSmall.copyWith(
                          color: theme.colorScheme.colorTextInverse,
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
      context.showSnackBar(title: "Name required", message: "Enter your name");
    } else if (email.isEmpty) {
      context.showSnackBar(title: "Email required", message: "Enter your email address");
    } else if (subject.isEmpty) {
      context.showSnackBar(title: "Subject required", message: "Enter subject");
    } else if (message.isEmpty) {
      context.showSnackBar(title: "Message text required", message: "Enter your message");
    } else {
      setState(() {
        _isLoading = true;
      });
      try {
        final response = await OthersRepository().sendMessage(
          name: name,
          email: email,
          subject: subject,
          message: message,
        );
        if (!mounted) return;
        if (response.statusCode == 200) {
          _showSuccessDialog(context);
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
                  "Your message has been successfully sent. Please follow up the email to continue.",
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
