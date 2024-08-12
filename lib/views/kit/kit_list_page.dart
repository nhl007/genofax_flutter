import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/kit_item_widget.dart';
import 'package:get/get.dart';

import '../../controller/kit_controller.dart';

class KitListPage extends StatefulWidget {
  const KitListPage({Key? key}) : super(key: key);

  @override
  State<KitListPage> createState() => _KitListPageState();
}

class _KitListPageState extends State<KitListPage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    kitController.fetchKitList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorPrimary,
        title: const Text("Your Kits"),
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: Column(
        children: [
          Expanded(
            child: GetX<KitController>(
              builder: (controller) {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: kitController.kitList.length,
                  itemBuilder: (context, index) {
                    //print(shopController.productList[index].node.images.edges[0].node.originalSrc);
                    return KitItemWidget(
                      kitInfo: kitController.kitList[index],
                      onClicked: () {},
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
