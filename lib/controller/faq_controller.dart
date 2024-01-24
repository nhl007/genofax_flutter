import 'package:genofax_flutter/repository/faq_repository.dart';
import 'package:get/get.dart';

import '../model/faq_item.dart';

class FaqController extends GetxController {
  var faqList = <FaqItem>[].obs;

  void fetchFaqList({required String type, String locale = "au"}) async {
    var faqListResponse = await FaqRepository().getFaqList(type: type, locale: locale);
    faqList.value = faqListResponse.data;
  }
}
