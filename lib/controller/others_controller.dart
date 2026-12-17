import 'package:genofax_flutter/controller/api_state_mixin.dart';
import 'package:genofax_flutter/model/blog.dart';
import 'package:genofax_flutter/repository/others_repository.dart';
import 'package:get/get.dart';

import '../model/faq_item.dart';

class OthersController extends GetxController with ApiStateMixin {
  var faqList = <FaqItem>[].obs;
  var isFaqLoading = true.obs;

  var blogList = <Blog>[].obs;
  var isBlogLoading = true.obs;

  Future<void> fetchFaqList({
    required String type,
    String locale = "au",
  }) {
    return guard(() async {
      faqList.clear();
      final FaqListResponse response =
          await OthersRepository().getFaqList(type: type, locale: locale);
      faqList.value = response.data;
    }, reason: 'GET /faqs', loading: isFaqLoading);
  }

  Future<void> fetchBlogList() {
    return guard(() async {
      blogList.clear();
      final BlogListResponse response = await OthersRepository().getBlogList();
      blogList.value = response.data ?? <Blog>[];
    }, reason: 'GET /blogs', loading: isBlogLoading);
  }
}
