import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/auth/register_page_2.dart';
import 'package:genofax_flutter/views/shop/public_shop_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';
import 'login_page.dart';

class RegisterPage1 extends StatelessWidget {
  const RegisterPage1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            Image.asset(
              "assets/images/ic_genofax_horizontal.png",
              width: 290,
              height: 80,
            ),
            const SizedBox(height: 30),
            MaterialButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const RegisterPage2();
                }));
              },
              color: MyTheme.colorBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "Register A Kit".toUpperCase(),
                style: TextStyle(
                    color: MyTheme.colorTextDark,
                    fontSize: MyTheme.textSizeSmall),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const LoginPage();
                }));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/ic_login.png",
                    height: 35,
                    width: 35,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Login to your genofax account".toUpperCase(),
                    style: textStyleSmallLight,
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => const PublicShopPage());
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/ic_shop.png",
                    height: 30,
                    width: 30,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Shop genofax products".toUpperCase(),
                    style: textStyleSmallLight,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
