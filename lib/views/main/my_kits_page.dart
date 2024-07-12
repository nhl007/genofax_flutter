import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/contact_us_card.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controller/kit_controller.dart';
import '../../widgets/others_kit_status_item_widget.dart';
import '../kit/add_kit/add_kit_page.dart';
import '../kit/report/kit_report_download_page.dart';
import '../questions/question_module_page.dart';

class MyKitsPage extends StatefulWidget {
  const MyKitsPage({super.key});

  @override
  State<MyKitsPage> createState() => _MyKitsPageState();
}

class _MyKitsPageState extends State<MyKitsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    kitController.fetchKitStatusList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
                color: MyTheme.colorAverage,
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
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  MyTheme.cornerRadiusRegular,
                ),
                border: Border.all(
                  color: MyTheme.colorSecondary,
                ),
              ),
              child: TabBar(
                padding: EdgeInsets.zero,
                controller: _tabController,
                indicator: BoxDecoration(
                  color: MyTheme.colorMenuBackground,
                  borderRadius: BorderRadius.circular(
                    MyTheme.cornerRadiusRegular,
                  ),
                ),
                labelStyle: textStyleSmall.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelPadding: EdgeInsets.zero,
                indicatorPadding: EdgeInsets.zero,
                unselectedLabelColor: MyTheme.colorItemDisabled,
                labelColor: Colors.white,
                tabs: const [
                  Tab(text: "Kits in My Journey"),
                  Tab(text: "Kits Given to Others"),
                ],
              ),
            ),
            SizedBox(
              height: 300,
              child: TabBarView(
                controller: _tabController,
                children: [
                  GetX<KitController>(
                    builder: (controller) {
                      return controller.myKitList.isNotEmpty
                          ? ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.myKitList.length,
                              itemBuilder: (context, index) {
                                return OthersKitStatusItemWidget(
                                  kitInfo: controller.myKitList[index],
                                  onClicked: () {
                                    _showKitInfoPopup(
                                      controller.myKitList[index],
                                    );
                                  },
                                );
                              },
                            )
                          : controller.isLoadingKitStatus.isTrue
                              ? SizedBox(
                                  width: context.width,
                                  height: context.height * 0.7,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: MyTheme.colorPrimary,
                                    ),
                                  ),
                                )
                              : _getEmptyLayout();
                    },
                  ),
                  GetX<KitController>(
                    builder: (controller) {
                      return controller.otherKitList.isNotEmpty
                          ? ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.otherKitList.length,
                              itemBuilder: (context, index) {
                                return OthersKitStatusItemWidget(
                                  kitInfo: controller.otherKitList[index],
                                  onClicked: () {
                                    if (controller.myKitList[index]
                                            .resultPublishedAt ==
                                        null) {
                                      Get.to(
                                        QuestionModulePage(
                                          kitInfo: controller.myKitList[index],
                                        ),
                                      );
                                    } else {
                                      Get.to(const KitReportDownloadPage());
                                    }
                                  },
                                );
                              },
                            )
                          : controller.isLoadingKitStatus.isTrue
                              ? SizedBox(
                                  width: context.width,
                                  height: context.height * 0.7,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: MyTheme.colorPrimary,
                                    ),
                                  ),
                                )
                              : _getEmptyLayout();
                    },
                  )
                ],
              ),
            ),
            ContactUsCard(onTap: () {
              _launchUrl(Uri.parse("https://genofax.com/contact-us"));
            }),
            SizedBox(
              height: MyTheme.marginLarge,
            ),
          ],
        ),
      ),
    );
  }

  _getEmptyLayout() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.3,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/icons/ic_no_data.png",
            height: 100,
            width: 100,
          ),
          SizedBox(
            height: MyTheme.marginSmall,
          ),
          Text(
            "Nothing to show",
            style: textStyleSmall,
          ),
        ],
      ),
    );
  }

  void _showKitInfoPopup(KitInfo kitInfo) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          content: Container(
            decoration: BoxDecoration(
              color: MyTheme.colorBackground,
              borderRadius: BorderRadius.circular(
                MyTheme.cornerRadiusRegular,
              ),
            ),
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  height: 30,
                  decoration: BoxDecoration(
                    color: MyTheme.colorSecondary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(MyTheme.cornerRadiusRegular),
                      topRight: Radius.circular(MyTheme.cornerRadiusRegular),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.close,
                          color: MyTheme.white,
                          size: 20,
                        ),
                      ),
                      SizedBox(
                        width: MyTheme.marginSmall,
                      ),
                    ],
                  ),
                ),
                _getPopupKitInfo(
                  Text(
                    "Purchased",
                    style: textStyleSmall,
                  ),
                  kitInfo.userRegisteredAt ?? DateTime.now(),
                ),
                Visibility(
                  visible: kitInfo.resultAnalysedAt != null,
                  child: _getPopupKitInfo(
                    Text(
                      "Sequenced",
                      style: textStyleSmall,
                    ),
                    kitInfo.resultAnalysedAt ?? DateTime.now(),
                  ),
                ),
                Visibility(
                  visible: kitInfo.resultPublishedAt != null,
                  child: _getPopupKitInfo(
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Report Ready",
                          style: textStyleSmall.copyWith(
                            color: MyTheme.colorAccent,
                          ),
                        ),
                        SizedBox(
                          width: MyTheme.marginExtraSmall,
                        ),
                        Icon(
                          Icons.remove_red_eye_outlined,
                          size: 15,
                          color: MyTheme.colorAccent,
                        )
                      ],
                    ),
                    kitInfo.resultPublishedAt ?? DateTime.now(),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginExtraSmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _getPopupKitInfo(Widget widget, DateTime date) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: MyTheme.marginExtraSmall,
        horizontal: MyTheme.marginSmall,
      ),
      child: Row(
        children: [
          Expanded(
            child: widget,
          ),
          Text(
            DateFormat("d/M/y").format(date),
            style: textStyleSmall,
          )
        ],
      ),
    );
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
