import 'package:flutter/material.dart';
import 'package:genofax_flutter/views/kit/report/kit_report_download_page.dart';
import 'package:genofax_flutter/views/questions/question_module_page.dart';
import 'package:get/get.dart';

import '../../controller/kit_controller.dart';
import '../../my_theme.dart';
import '../../widgets/others_kit_status_item_widget.dart';

class KitProgressListPage extends StatefulWidget {
  const KitProgressListPage({super.key});

  @override
  State<KitProgressListPage> createState() => _KitProgressListPageState();
}

class _KitProgressListPageState extends State<KitProgressListPage> {
  final kitController = Get.put(KitController());

  @override
  void initState() {
    kitController.fetchKitStatusList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: MyTheme.colorPrimary,
          title: const Text(
            "My Kits",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            splashRadius: 20,
            icon: Icon(
              Icons.arrow_back,
              color: MyTheme.white,
            ),
          ),
          bottom: TabBar(
            unselectedLabelColor: MyTheme.textFieldGrey,
            labelStyle: textStyleLarge.copyWith(
              color: Colors.white,
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: MyTheme.white,
            tabs: const [
              Tab(
                text: "Kits In My Journey",
              ),
              Tab(
                text: "Kits Given To Others",
              )
            ],
          ),
        ),
        backgroundColor: MyTheme.colorBackground,
        body: TabBarView(
          children: [
            SingleChildScrollView(
              child: GetX<KitController>(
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
                                if (controller.myKitList[index].resultPublishedAt == null) {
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
              ),
            ),
            SingleChildScrollView(
              child: GetX<KitController>(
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
                                if (controller.myKitList[index].resultPublishedAt == null) {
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getEmptyLayout() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/icons/ic_no_data.png",
            height: 150,
            width: 150,
          ),
          SizedBox(
            height: MyTheme.marginSmall,
          ),
          Text(
            "Nothing to show",
            style: textStyleRegular,
          ),
          SizedBox(
            height: MyTheme.marginExtraLarge,
          ),
        ],
      ),
    );
  }
}
