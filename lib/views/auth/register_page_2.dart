import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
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
            padding: EdgeInsets.only(left: MyTheme.marginRegular),
            icon: Image.asset(
              "assets/icons/ic_back_arrow.png",
              height: 40,
              width: 40,
              color: MyTheme.colorBackground,
            ),
            onPressed: () => Navigator.of(context).pop(),
          )),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background_auth_screen.png"),
            fit: BoxFit.cover,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            Text(
              "Register Your Kit",
              style: TextStyle(
                fontFamily: 'Wulkan',
                fontSize: 35,
                color: MyTheme.white,
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Text(
              "Let's get you started! Have you registered a kit before?",
              style: textStyleNormalLight,
            ),
            SizedBox(height: MyTheme.marginLarge),
            MaterialButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const RegisterPage3();
                }));
              },
              color: MyTheme.colorPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "No, i have not registered a kit".toUpperCase(),
                style: TextStyle(
                    color: MyTheme.white, fontSize: MyTheme.textSizeSmall),
              ),
            ),
            SizedBox(height: MyTheme.marginSmall),
            MaterialButton(
              onPressed: () {
                Get.to(() => const LoginPage());
              },
              color: MyTheme.colorBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "Yes, i have registered a kit before".toUpperCase(),
                style: TextStyle(
                    color: MyTheme.colorTextDark,
                    fontSize: MyTheme.textSizeSmall),
              ),
            ),
            SizedBox(
              height: MyTheme.marginLarge,
            ),
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            Text(
              "If you are registering a kit for a family member,",
              style: TextStyle(
                  color: MyTheme.white, fontSize: MyTheme.textSizeRegular),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                "click here for more information.",
                style: TextStyle(
                    color: MyTheme.white,
                    fontSize: MyTheme.textSizeRegular,
                    decoration: TextDecoration.underline),
              ),
            )
          ],
        ),
      ),
    );
  }
}
