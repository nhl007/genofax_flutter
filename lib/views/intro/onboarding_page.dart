import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/registration_page.dart';
import 'package:genofax_flutter/views/shop/public_shop_page.dart';
import 'package:get/get.dart';

import '../../model/onboarding_content_item.dart';
import '../auth/login_page.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({Key? key}) : super(key: key);

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  int currentIndex = 0;
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/images/background_auth_screen.png",
            ),
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginRegular,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: contents.length,
                onPageChanged: (int index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (_, i) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 40,
                      horizontal: MyTheme.marginSmall,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SizedBox(
                            height: MyTheme.marginRegular,
                          ),
                          Expanded(
                            child: Image.asset(
                              contents[i].image,
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginRegular,
                          ),
                          Text(
                            contents[i].title,
                            textAlign: TextAlign.center,
                            style: textStyleHeadingSmall.copyWith(
                              color: Colors.white,
                              fontFamily: 'Wulkan',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginSmall,
                          ),
                          Text(
                            contents[i].description,
                            textAlign: TextAlign.center,
                            style: textStyleRegular.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginRegular,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                contents.length,
                (index) => buildDot(index, context),
              ),
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Visibility(
              visible: !Variables.isUserFromUSA,
              child: Padding(
                padding: EdgeInsets.only(
                  left: MyTheme.marginSmall,
                  right: MyTheme.marginSmall,
                  bottom: MyTheme.marginExtraSmall,
                ),
                child: MaterialButton(
                  onPressed: () {
                    Get.to(() => const PublicShopPage());
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  minWidth: double.infinity,
                  height: 45,
                  color: MyTheme.colorPrimary,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icons/ic_shopping_bag.png",
                        width: 20,
                        height: 20,
                        color: MyTheme.white,
                      ),
                      SizedBox(
                        width: MyTheme.marginSmall,
                      ),
                      Text(
                        "Shop genofax® products".toUpperCase(),
                        style: TextStyle(
                          color: MyTheme.white,
                          fontSize: MyTheme.textSizeSmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginSmall,
                vertical: MyTheme.marginSmall,
              ),
              child: ButtonTheme(
                height: 45,
                minWidth: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Get.to(() => LoginPage());
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: BorderSide(width: 1.0, color: MyTheme.white),
                    minimumSize: const Size.fromHeight(45),
                  ),
                  child: Text(
                    "Login".toUpperCase(),
                    style: TextStyle(
                      color: MyTheme.white,
                      fontSize: MyTheme.textSizeSmall,
                    ),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => const RegistrationPage());
              },
              child: Text(
                "New to Genofax®?  Register",
                style: textStyleLarge.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }

  Container buildDot(int index, BuildContext context) {
    return Container(
      height: currentIndex == index ? 12 : 10,
      width: currentIndex == index ? 12 : 10,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentIndex == index ? MyTheme.colorPrimary : MyTheme.colorViewBackground,
      ),
    );
  }
}
