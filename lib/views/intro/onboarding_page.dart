import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/auth/registration_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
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
      body: SafeArea(
        child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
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
                    padding: const EdgeInsets.symmetric(
                      vertical: 40,
                      horizontal: Dimens.marginSmall,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          const SizedBox(
                            height: Dimens.marginRegular,
                          ),
                          Expanded(
                            child: Image.asset(
                              contents[i].image,
                            ),
                          ),
                          const SizedBox(
                            height: Dimens.marginRegular,
                          ),
                          Text(
                            contents[i].title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const SizedBox(
                            height: Dimens.marginSmall,
                          ),
                          Text(
                            contents[i].description,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(
                            height: Dimens.marginRegular,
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
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            Visibility(
              visible: !Variables.isUserFromUSA,
              child: MaterialButton(
                elevation: 0,
                hoverElevation: 0,
                focusElevation: 0,
                highlightElevation: 0,
                onPressed: () {
                  Get.to(() => const ShopPage());
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    Dimens.cornerRadiusRegular,
                  ),
                ),
                minWidth: 150,
                color: Theme.of(context).colorScheme.colorPrimary,
                child: Text(
                  "Shop Now",
                  style: CommonTextStyle.titleSmall.copyWith(
                    color: Theme.of(context).colorScheme.colorTextInverse,
                  ),
                ),
              ),
            ),
            Visibility(
              visible: !Variables.isUserFromUSA,
              child: const SizedBox(
                height: Dimens.marginExtraLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Dimens.marginSmall,
                vertical: Dimens.marginSmall,
              ),
              child: MaterialButton(
                onPressed: () {
                  Get.to(() => const LoginPage());
                },
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minWidth: 150,
                height: 50,
                color: Theme.of(context).colorScheme.colorBackgroundButton,
                child: Text(
                  "Log In",
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ),
            const SizedBox(
              height: Dimens.marginLarge,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "New to Genofax®?",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const RegistrationPage());
                  },
                  child: Text(
                    " Register",
                    style: Theme.of(context).textTheme.titleSmall,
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
      ),
    );
  }

  Container buildDot(int index, BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      height: currentIndex == index ? 12 : 10,
      width: currentIndex == index ? 12 : 10,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentIndex == index ? colorScheme.colorPrimary : colorScheme.colorBackgroundDisabled,
      ),
    );
  }
}
