import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/widgets/kit_progress_item_widget.dart';
import 'package:get/get.dart';

import '../../theme/style.dart';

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
      backgroundColor: ThemeColors.colorBackground,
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
                            color: ThemeColors.white,
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(
                                  left: ThemeColors.marginRegular, right: ThemeColors.marginRegular, top: 10, bottom: 40),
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
                                    height: ThemeColors.marginSmall,
                                  ),
                                  Image.asset(
                                    "assets/icons/ic_line_decor.png",
                                    width: 100,
                                    height: 6,
                                  ),
                                  SizedBox(
                                    height: ThemeColors.marginExtraSmall,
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
                                decoration: BoxDecoration(color: ThemeColors.colorAccent, shape: BoxShape.circle),
                                child: Padding(
                                  padding: EdgeInsets.all(ThemeColors.marginExtraSmall),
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
                horizontal: ThemeColors.marginMedium,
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
                              color: ThemeColors.colorPrimary,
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
