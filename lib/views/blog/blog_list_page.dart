import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/blog/blog_details_page.dart';
import 'package:genofax_flutter/widgets/blog_widget.dart';
import 'package:get/get.dart';

import '../../controller/others_controller.dart';
import '../../theme/style.dart';

class BlogListPage extends StatefulWidget {
  const BlogListPage({super.key});

  @override
  State<BlogListPage> createState() => _BlogListPageState();
}

class _BlogListPageState extends State<BlogListPage> {
  var othersController = Get.put(OthersController());

  @override
  void initState() {
    othersController.fetchBlogList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Blogs",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorTertiary,
          ),
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: ThemeColors.marginRegular,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              GetX<OthersController>(
                builder: (controller) {
                  return controller.blogList.isNotEmpty
                      ? ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          itemCount: controller.blogList.length,
                          itemBuilder: (context, index) {
                            return BlogWidget(
                              blog: controller.blogList[index],
                              onClicked: () {
                                Get.to(() => BlogDetailsPage(blog: controller.blogList[index]));
                              },
                            );
                          },
                        )
                      : controller.isBlogLoading.value
                          ? SizedBox(
                              width: context.width,
                              height: context.height * 0.7,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: theme.colorScheme.colorPrimary,
                                ),
                              ),
                            )
                          : _emptyLayout();
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  _emptyLayout() {
    final theme = Theme.of(context);
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/icons/ic_no_data.png",
            height: 120,
            width: 120,
            color: theme.colorScheme.colorTextDisabled,
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          Text(
            "Nothing to show",
            style: CommonTextStyle.bodyMedium.copyWith(
              color: theme.colorScheme.colorTextDisabled,
            ),
          ),
        ],
      ),
    );
  }
}
