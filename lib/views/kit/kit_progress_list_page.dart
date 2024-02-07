import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/kit_controller.dart';
import '../../my_theme.dart';
import '../../widgets/kit_progress_item_widget.dart';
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
            tabs: [
              Text(
                "Kits In My Journey",
                style: textStyleLarge.copyWith(
                  color: Colors.white,
                ),
              ),
              Text(
                "Kits Given To Others",
                style: textStyleLarge.copyWith(
                  color: Colors.white,
                ),
              ),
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
                            );
                          },
                        )
                      : SizedBox(
                          width: context.width,
                          height: context.height * 0.7,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: MyTheme.colorPrimary,
                            ),
                          ),
                        );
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
                            );
                          },
                        )
                      : SizedBox(
                          width: context.width,
                          height: context.height * 0.7,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: MyTheme.colorPrimary,
                            ),
                          ),
                        );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
