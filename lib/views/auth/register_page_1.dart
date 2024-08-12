import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/auth/register_page_2.dart';
import 'package:genofax_flutter/views/shop/public_shop_page.dart';
import 'package:get/get.dart';

import '../../theme/style.dart';
import 'login_page.dart';

class RegisterPage1 extends StatelessWidget {
  const RegisterPage1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.colorBackground,
      body: Container(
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
              color: ThemeColors.colorBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "Register A Kit".toUpperCase(),
                style: TextStyle(color: ThemeColors.colorTextPrimary, fontSize: ThemeColors.textSizeSmall),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return LoginPage();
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
