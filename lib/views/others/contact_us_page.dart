import 'package:flutter/material.dart';
import 'package:genofax_flutter/widgets/input_field.dart';

import '../../my_theme.dart';
import '../../widgets/custom_card.dart';

class ContactUsPage extends StatefulWidget {
  const ContactUsPage({super.key});

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Contact Us",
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
              _headerCard(),
              SizedBox(
                height: MyTheme.marginRegular,
              ),
              _contactUsForm(),
              SizedBox(
                height: MyTheme.marginExtraLarge,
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
              color: MyTheme.colorMenuBackground,
            ),
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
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
            height: MyTheme.marginMedium,
          ),
          InputField(hint: "Name"),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          InputField(hint: "Your Email"),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          InputField(hint: "Subject"),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          InputField(hint: "Message"),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: Center(
              child: MaterialButton(
                onPressed: () {
                  if (!_isLoading) {}
                },
                color: MyTheme.colorMenuBackground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    MyTheme.cornerRadiusRegular,
                  ),
                ),
                minWidth: 150,
                height: 40,
                elevation: MyTheme.cardElevationRegular,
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
                          color: MyTheme.white,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
