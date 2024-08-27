import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/settings/appearance_page.dart';
import 'package:get/get.dart';

import '../../theme/style.dart';
import '../../widgets/custom_card.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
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
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorTertiary,
          ),
        ),
      ),
      body: Container(
        margin: EdgeInsets.all(
          ThemeColors.marginRegular,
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
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _settingContent(
              theme: theme,
              title: "App Lock",
              onClick: () {},
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _settingContent(
              theme: theme,
              title: "Share Feedback",
              onClick: () {},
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
}
