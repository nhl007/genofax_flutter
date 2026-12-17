import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/biometric_controller.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/custom_switch.dart';
import 'package:get/get.dart';

import '../../theme/dimens.dart';

class AppLockPage extends StatefulWidget {
  const AppLockPage({super.key});

  @override
  State<AppLockPage> createState() => _AppLockPageState();
}

class _AppLockPageState extends State<AppLockPage> {
  final BiometricController biometricController = Get.put(BiometricController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "App Lock",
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
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.marginRegular,
          ),
          child: Column(
            children: [
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Biometric Authentication",
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        Obx(() {
                          return CustomSwitch(
                            value: biometricController.isBiometricEnabled.value,
                            onChanged: (bool value) async {
                              if (value) {
                                await biometricController.toggleBiometric(value);
                              } else {
                                _showBiometricDisableDialog(context);
                              }
                            },
                          );
                        }),
                      ],
                    ),
                    Text(
                      "Require Face-Id, Fingerprint or passcode",
                      style: CommonTextStyle.bodySmall.copyWith(
                        color: theme.colorScheme.colorTextSubtitle,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _showBiometricDisableDialog(BuildContext context) {
    final theme = Theme.of(context);
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          content: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            padding: const EdgeInsets.symmetric(
              horizontal: Dimens.marginMedium,
              vertical: Dimens.marginExtraSmall,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(
                Dimens.cornerRadiusRegular,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: Dimens.marginExtraSmall,
                ),
                Text(
                  "Disable Biometric Authentication",
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                Text(
                  "Are you sure you want to disable biometric authentication?",
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(
                  height: Dimens.marginRegular,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MaterialButton(
                      elevation: 0,
                      hoverElevation: 0,
                      focusElevation: 0,
                      highlightElevation: 0,
                      minWidth: 100,
                      height: 40,
                      color: Theme.of(context).cardColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Dimens.cornerRadiusRegular,
                        ),
                        side: BorderSide(
                          color: theme.colorScheme.colorBackgroundDisabled,
                          width: 0.5,
                        ),
                      ),
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        "Cancel",
                        style: CommonTextStyle.bodyMedium.copyWith(
                          color: theme.colorScheme.colorTextDisabled,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: Dimens.marginExtraSmall,
                    ),
                    MaterialButton(
                      elevation: 0,
                      hoverElevation: 0,
                      focusElevation: 0,
                      highlightElevation: 0,
                      minWidth: 100,
                      height: 40,
                      color: theme.colorScheme.colorWarning,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Dimens.cornerRadiusRegular,
                        ),
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                        await biometricController.toggleBiometric(false);
                      },
                      child: Text(
                        "Yes",
                        style: CommonTextStyle.bodyMedium.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
