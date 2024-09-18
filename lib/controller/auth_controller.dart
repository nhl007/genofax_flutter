import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:get/state_manager.dart';

import '../model/user.dart';

class AuthController extends GetxController {
  var userInfo = User().obs;

  String get userName =>
      userInfo.value.name == null ? "" : userInfo.value.name!;

  String get userEmail =>
      userInfo.value.email == null ? "" : userInfo.value.email!;

  String get userPhone =>
      userInfo.value.phone == null ? "" : userInfo.value.phone!;

  bool get isEmailVerified => userInfo.value.isEmailVerified == null
      ? false
      : userInfo.value.isEmailVerified!;

  bool get isPhoneVerified => userInfo.value.isPhoneVerified == null
      ? false
      : userInfo.value.isPhoneVerified!;

  bool get hasReport =>
      userInfo.value.hasReport == null ? false : userInfo.value.hasReport!;

  bool get hasKit =>
      userInfo.value.hasKit == null ? false : userInfo.value.hasKit!;

  bool get isUserInfoLoaded => userInfo.value.email == null ? false : true;
  var isLoading = false.obs;

  void fetchUserProfile() async {
    isLoading.value = true;
    var userProfileResponse = await AuthRepository().getUserProfileRes();
    userInfo.value = userProfileResponse.user!;
    Variables.hasKit =
        userInfo.value.hasKit == null ? false : userInfo.value.hasKit!;
    Variables.hasReport =
        userInfo.value.hasReport == null ? false : userInfo.value.hasReport!;
    isLoading.value = false;
  }
}
