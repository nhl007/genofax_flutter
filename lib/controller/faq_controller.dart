import 'package:genofax_flutter/repository/others_repository.dart';
import 'package:get/get.dart';

import '../model/faq_item.dart';

class FaqController extends GetxController {
  var faqList = <FaqItem>[].obs;
  var isLoading = true.obs;

  void fetchFaqList({required String type, String locale = "au"}) async {
    isLoading.value = true;
    faqList.clear();
    var faqListResponse =
        await OthersRepository().getFaqList(type: type, locale: locale);
    faqList.value = faqListResponse.data;
    isLoading.value = false;
  }
}
