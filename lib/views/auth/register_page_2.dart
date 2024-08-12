import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/views/auth/login_page.dart';
import 'package:genofax_flutter/views/auth/register_page_3.dart';
import 'package:get/get.dart';

class RegisterPage2 extends StatelessWidget {
  const RegisterPage2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            padding: EdgeInsets.only(left: ThemeColors.marginRegular),
            icon: Image.asset(
              "assets/icons/ic_back_arrow.png",
              height: 40,
              width: 40,
              color: ThemeColors.colorBackground,
            ),
            onPressed: () => Navigator.of(context).pop(),
          )),
      backgroundColor: ThemeColors.colorBackground,
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            Text(
              "Register Your Kit",
              style: TextStyle(
                fontFamily: 'Wulkan',
                fontSize: 35,
                color: ThemeColors.white,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            Text(
              "Let's get you started! Have you registered a kit before?",
              style: textStyleRegularLight,
            ),
            SizedBox(height: ThemeColors.marginLarge),
            MaterialButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const RegisterPage3();
                }));
              },
              color: ThemeColors.colorPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "No, i have not registered a kit".toUpperCase(),
                style: TextStyle(color: ThemeColors.white, fontSize: ThemeColors.textSizeSmall),
              ),
            ),
            SizedBox(height: ThemeColors.marginSmall),
            MaterialButton(
              onPressed: () {
                Get.to(() => LoginPage());
              },
              color: ThemeColors.colorBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "Yes, i have registered a kit before".toUpperCase(),
                style: TextStyle(color: ThemeColors.colorTextPrimary, fontSize: ThemeColors.textSizeSmall),
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
          ],
        ),
      ),
    );
  }
}
