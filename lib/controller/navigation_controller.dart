import 'package:get/get.dart';

class NavigationController extends GetxController {
  var selectedNavigation = 0.obs;
  var hasReport = false.obs;

  void updateSelection(int index) {
    selectedNavigation.value = index;
  }

  void updateReportStatus(bool hasRep) {
    hasReport.value = hasRep;
  }
}
