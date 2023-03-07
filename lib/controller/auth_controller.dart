import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:get/state_manager.dart';

import '../model/user.dart';

class AuthController extends GetxController {
  var userInfo = User().obs;

  String get userName =>
      userInfo.value.name == null ? "" : userInfo.value.name!;

  String get userEmail =>
      userInfo.value.email == null ? "" : userInfo.value.email!;

  void fetchUserProfile() async {
    var userProfileResponse = await AuthRepository().getUserProfileRes();
    userInfo.value = userProfileResponse.user!;
  }
}
