import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/settings/app_lock_page.dart';
import 'package:genofax_flutter/views/settings/appearance_page.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controller/biometric_controller.dart';
import '../../theme/dimens.dart';
import '../../widgets/custom_card.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final BiometricController biometricController = Get.put(BiometricController());

    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: Container(
        margin: const EdgeInsets.all(
          Dimens.marginRegular,
        ),
        child: Column(
          children: [
            _settingContent(
              theme: theme,
              title: "Appearance",
              onClick: () {
                Get.to(() => const AppearancePage());
              },
            ),
            Obx(
              () => Visibility(
                visible: biometricController.isBiometricSupported.value,
                child: Column(
                  children: [
                    const SizedBox(
                      height: Dimens.marginRegular,
                    ),
                    _settingContent(
                      theme: theme,
                      title: "App Lock",
                      onClick: () {
                        Get.to(() => const AppLockPage());
                      },
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _settingContent(
              theme: theme,
              title: "Share Feedback",
              onClick: () {
                _openAppInAppStore();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingContent({required ThemeData theme, required String title, required VoidCallback onClick}) {
    return GestureDetector(
      onTap: onClick,
      child: CustomCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.titleSmall,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: theme.colorScheme.colorHighlight,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  _openAppInAppStore() {
    if (Platform.isAndroid || Platform.isIOS) {
      final appId = Platform.isAndroid ? 'com.genofax.app' : '1582401116';
      final url = Uri.parse(
        Platform.isAndroid ? "market://details?id=$appId" : "https://apps.apple.com/au/app/genofax/id1659824945",
      );
      launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
