import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:get/get.dart';

import '../../model/onboarding_content_item.dart';
import '../auth/login_page.dart';
import '../auth/register_page_1.dart';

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
            image: AssetImage("assets/images/background_auth_screen.png"),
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
                    padding: const EdgeInsets.all(40),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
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
                            ),
                          ),
                          SizedBox(height: MyTheme.marginSmall),
                          Text(
                            contents[i].description,
                            textAlign: TextAlign.center,
                            style: textStyleNormal.copyWith(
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
            Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                  vertical: MyTheme.marginRegular,
                ),
                child: MaterialButton(
                  onPressed: () {
                    Get.to(const LoginPage());
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  minWidth: double.infinity,
                  height: 45,
                  color: MyTheme.colorPrimary,
                  child: Text(
                    "Login".toUpperCase(),
                    style: TextStyle(
                        color: MyTheme.white, fontSize: MyTheme.textSizeSmall),
                  ),
                )),
            GestureDetector(
              onTap: () {
                Get.to(() => const RegisterPage1());
              },
              child: Text(
                "New to Genofax?  Register",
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
        color: currentIndex == index
            ? Theme.of(context).primaryColor
            : MyTheme.colorViewBackground,
      ),
    );
  }
}
