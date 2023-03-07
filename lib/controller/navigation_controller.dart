import 'package:get/get.dart';

class NavigationController extends GetxController {
  var selectedNavigation = 0.obs;

  void updateSelection(int index) {
    selectedNavigation.value = index;
  }
}
