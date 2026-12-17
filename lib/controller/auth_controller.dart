import 'package:genofax_flutter/controller/api_state_mixin.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:get/get.dart';

import '../model/user.dart';

class AuthController extends GetxController with ApiStateMixin {
  var userInfo = User().obs;

  String get userName => userInfo.value.name ?? "";

  String get userEmail => userInfo.value.email ?? "";

  String get userPhone => userInfo.value.phone ?? "";

  bool get isEmailVerified => userInfo.value.isEmailVerified ?? false;

  bool get isPhoneVerified => userInfo.value.isPhoneVerified ?? false;

  bool get hasReport => userInfo.value.hasReport ?? false;

  bool get hasKit => userInfo.value.hasKit ?? false;

  bool get isUserInfoLoaded => userInfo.value.email != null;

  var isLoading = false.obs;

  Future<void> fetchUserProfile() {
    return guard(() async {
      final AuthResponse response = await AuthRepository().getUserProfileRes();
      final User? user = response.user;
      if (user == null) return;
      userInfo.value = user;
      Variables.hasKit = user.hasKit ?? false;
      Variables.hasReport = user.hasReport ?? false;
    }, reason: 'POST /user', loading: isLoading);
  }
}
