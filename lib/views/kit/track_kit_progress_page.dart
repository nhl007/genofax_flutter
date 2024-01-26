import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/widgets/kit_progress_item_widget.dart';
import 'package:get/get.dart';

import '../../my_theme.dart';

class TrackKitProgressPage extends StatefulWidget {
  const TrackKitProgressPage({Key? key}) : super(key: key);

  @override
  State<TrackKitProgressPage> createState() => _TrackKitProgressPageState();
}

class _TrackKitProgressPageState extends State<TrackKitProgressPage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    kitController.fetchKitList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 30),
                          child: Card(
                            color: MyTheme.white,
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(
                                  left: MyTheme.marginRegular, right: MyTheme.marginRegular, top: 10, bottom: 40),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 70,
                                  ),
                                  Text(
                                    "Track Sample Status",
                                    style: textStyleSubHeadingLarge,
                                  ),
                                  SizedBox(
                                    height: MyTheme.marginSmall,
                                  ),
                                  Image.asset(
                                    "assets/icons/ic_line_decor.png",
                                    width: 100,
                                    height: 6,
                                  ),
                                  SizedBox(
                                    height: MyTheme.marginExtraSmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 15,
                          bottom: 15,
                          child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                decoration: BoxDecoration(color: MyTheme.colorAccent, shape: BoxShape.circle),
                                child: Padding(
                                  padding: EdgeInsets.all(MyTheme.marginExtraSmall),
                                  child: const Icon(
                                    Icons.arrow_back,
                                    size: 25,
                                    color: Colors.white,
                                  ),
                                ),
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginMedium,
              ),
              child: GetX<KitController>(
                builder: (controller) {
                  return kitController.kitList.isNotEmpty
                      ? ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: kitController.kitList.length,
                          itemBuilder: (context, index) {
                            return KitProgressItemWidget(
                              kitInfo: kitController.kitList[index],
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
          ),
        ],
      ),
    );
  }
}
