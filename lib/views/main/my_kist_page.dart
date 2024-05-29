import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:get/get.dart';

import '../kit/add_kit/add_kit_page.dart';

class MyKitsPage extends StatefulWidget {
  const MyKitsPage({super.key});

  @override
  State<MyKitsPage> createState() => _MyKitsPageState();
}

class _MyKitsPageState extends State<MyKitsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "My Kits",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          splashRadius: 20,
          icon: Icon(
            size: 24,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginRegular,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Card(
              color: MyTheme.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  MyTheme.cornerRadiusRegular,
                ),
              ),
              elevation: MyTheme.cardElevationRegular,
              child: Container(
                decoration: BoxDecoration(
                  color: MyTheme.colorCardBackground,
                  borderRadius: BorderRadius.circular(
                    MyTheme.cornerRadiusRegular,
                  ),
                ),
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginSmall,
                  vertical: MyTheme.marginMedium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hello!",
                      style: textStyleSubHeading.copyWith(
                        color: MyTheme.colorSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginExtraSmall,
                    ),
                    Text(
                      "You will find comprehensive details about all your kits on this page, both those you’ve added for yourself and those you’ve given to others.",
                      style: textStyleSmall,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Text(
              "This section provides real-time updates on the current progress of each kit, ensuring you stay informed every step of the way.",
              style: textStyleSmall.copyWith(
                color: MyTheme.colorSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            MaterialButton(
              elevation: 0,
              hoverElevation: 0,
              focusElevation: 0,
              highlightElevation: 0,
              minWidth: 150,
              onPressed: () {
                Get.to(() => AddKitPage());
              },
              color: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              height: 40,
              child: Text(
                "Add Kit",
                style: TextStyle(
                  color: MyTheme.white,
                  fontSize: MyTheme.textSizeSmall,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
