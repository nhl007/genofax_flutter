import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';

import '../../controller/theme_controller.dart';
import '../../theme/style.dart';

class AppearancePage extends StatefulWidget {
  const AppearancePage({super.key});

  @override
  State<AppearancePage> createState() => _AppearancePageState();
}

class _AppearancePageState extends State<AppearancePage> {
  final ThemeController themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Appearance",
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
            Obx(() {
              return CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Theme",
                      style: theme.textTheme.titleMedium,
                    ),
                    SizedBox(
                      height: ThemeColors.marginMedium,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildThemeOption(
                          context,
                          themeController.themeMode.value == ThemeMode.light,
                          "Light",
                          "assets/images/image_theme_mode_light.png",
                          () {
                            themeController.setLightTheme();
                          },
                        ),
                        _buildThemeOption(
                          context,
                          themeController.themeMode.value == ThemeMode.dark,
                          "Dark",
                          "assets/images/image_theme_mode_dark.png",
                          () {
                            themeController.setDarkTheme();
                          },
                        ),
                        _buildThemeOption(
                          context,
                          themeController.themeMode.value == ThemeMode.system,
                          "System",
                          "assets/images/image_theme_mode_system.png",
                          () {
                            themeController.setSystemTheme();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption(BuildContext context, bool isSelected, String label, String image, VoidCallback onTap) {
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(
                ThemeColors.marginSmall,
              ),
              decoration: BoxDecoration(
                border: isSelected
                    ? Border.all(
                        color: theme.colorScheme.colorHighlight,
                        width: 2,
                      )
                    : null,
                borderRadius: BorderRadius.circular(
                  ThemeColors.cornerRadiusLarge,
                ),
                color: Theme.of(context).cardColor,
              ),
              child: Image.asset(
                image,
                width: 50,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginMedium,
            ),
            Text(
              label,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
