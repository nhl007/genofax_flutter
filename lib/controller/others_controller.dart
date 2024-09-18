import 'package:genofax_flutter/model/blog.dart';
import 'package:genofax_flutter/repository/others_repository.dart';
import 'package:get/get.dart';

import '../model/faq_item.dart';

class OthersController extends GetxController {
  var faqList = <FaqItem>[].obs;
  var isFaqLoading = true.obs;

  var blogList = <Blog>[].obs;
  var isBlogLoading = true.obs;

  void fetchFaqList({required String type, String locale = "au"}) async {
    isFaqLoading.value = true;
    faqList.clear();
    var faqListResponse = await OthersRepository().getFaqList(type: type, locale: locale);
    faqList.value = faqListResponse.data;
    isFaqLoading.value = false;
  }

  Future<void> fetchBlogList() async {
    isBlogLoading.value = true;
    blogList.clear();
    var blogListResponse = await OthersRepository().getBolgList();
    blogList.value = blogListResponse.data!;
    isBlogLoading.value = false;
  }
}
