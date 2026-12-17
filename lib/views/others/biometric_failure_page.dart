import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

class BiometricFailurePage extends StatelessWidget {
  final VoidCallback onRetry;

  const BiometricFailurePage({Key? key, required this.onRetry}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.canvasColor,
      body: SafeArea(
        child: Container(
        margin: const EdgeInsets.all(
          Dimens.marginRegular,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Image.asset(
                "assets/images/ic_genofax.png",
                height: 78,
                width: 50,
                color: theme.colorScheme.colorPrimary,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              Text(
                "Authentication Failed",
                style: theme.textTheme.titleMedium,
              ),
              const Spacer(),
              MaterialButton(
                onPressed: onRetry,
                elevation: 0,
                focusElevation: 0,
                highlightElevation: 0,
                hoverElevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    Dimens.cornerRadiusRegular,
                  ),
                ),
                color: theme.colorScheme.colorBackgroundTertiary,
                minWidth: double.infinity,
                child: Text(
                  "Unlock with biometrics",
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              const SizedBox(
                height: Dimens.marginExtraLarge,
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
