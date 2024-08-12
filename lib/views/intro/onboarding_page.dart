import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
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
        color: ThemeColors.colorBackground,
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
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
                      horizontal: ThemeColors.marginSmall,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SizedBox(
                            height: ThemeColors.marginRegular,
                          ),
                          Expanded(
                            child: Image.asset(
                              contents[i].image,
                            ),
                          ),
                          SizedBox(
                            height: ThemeColors.marginRegular,
                          ),
                          Text(
                            contents[i].title,
                            textAlign: TextAlign.center,
                            style: textStyleSubHeading.copyWith(
                              color: ThemeColors.colorTextPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: ThemeColors.marginSmall,
                          ),
                          Text(
                            contents[i].description,
                            textAlign: TextAlign.center,
                            style: textStyleSmall.copyWith(
                              color: ThemeColors.colorTextPrimary,
                            ),
                          ),
                          SizedBox(
                            height: ThemeColors.marginRegular,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Visibility(
              visible: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  contents.length,
                  (index) => buildDot(index, context),
                ),
              ),
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            Visibility(
              visible: !Variables.isUserFromUSA,
              child: MaterialButton(
                elevation: 0,
                hoverElevation: 0,
                focusElevation: 0,
                highlightElevation: 0,
                onPressed: () {
                  Get.to(() => const PublicShopPage());
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                ),
                minWidth: 150,
                color: ThemeColors.colorMenuBackground,
                child: Text(
                  "Shop Now",
                  style: textStyleSmall.copyWith(
                    color: ThemeColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Visibility(
              visible: !Variables.isUserFromUSA,
              child: SizedBox(
                height: ThemeColors.marginExtraLarge,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ThemeColors.marginSmall,
                vertical: ThemeColors.marginSmall,
              ),
              child: MaterialButton(
                onPressed: () {
                  Get.to(() => LoginPage());
                },
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minWidth: 150,
                height: 50,
                color: ThemeColors.colorButtonBackground,
                child: Text(
                  "Log In",
                  style: textStyleSmall.copyWith(
                    color: ThemeColors.colorTextPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: ThemeColors.marginLarge,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "New to Genofax®?",
                  style: textStyleSmall.copyWith(
                    color: ThemeColors.colorTextPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const RegistrationPage());
                  },
                  child: Text(
                    " Register",
                    style: textStyleRegular.copyWith(
                      color: ThemeColors.colorTextPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 60,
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
        color: currentIndex == index
            ? ThemeColors.colorPrimary
            : ThemeColors.colorViewBackground,
      ),
    );
  }
}
