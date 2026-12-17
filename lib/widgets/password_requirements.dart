import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

import '../theme/dimens.dart';

class PasswordRequirements extends StatelessWidget {
  final bool isPasswordValid;
  final bool isPasswordEightCharacters;
  final bool hasPasswordOneLowercase;
  final bool hasPasswordOneUppercase;
  final bool hasPasswordOneNumber;
  final bool hasPasswordOnSpacialChar;

  const PasswordRequirements({
    Key? key,
    required this.isPasswordValid,
    required this.isPasswordEightCharacters,
    required this.hasPasswordOneLowercase,
    required this.hasPasswordOneUppercase,
    required this.hasPasswordOneNumber,
    required this.hasPasswordOnSpacialChar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const iconSize = 18.0;
    const margin = Dimens.marginExtraSmall;
    final requirements = [
      {
        'condition': isPasswordEightCharacters,
        'text': '8 characters minimum',
      },
      {
        'condition': hasPasswordOneLowercase,
        'text': 'One lowercase character',
      },
      {
        'condition': hasPasswordOneUppercase,
        'text': 'One uppercase character',
      },
      {
        'condition': hasPasswordOneNumber,
        'text': 'One number',
      },
      {
        'condition': hasPasswordOnSpacialChar,
        'text': 'One special character',
      },
    ];

    return Visibility(
      visible: !isPasswordValid,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: requirements.map((req) {
          bool condition = req['condition'] as bool;
          String text = req['text'] as String;
          return Padding(
            padding: const EdgeInsets.only(
              bottom: margin,
            ),
            child: Row(
              children: [
                Icon(
                  condition ? Icons.check : Icons.close,
                  color: condition ? theme.colorScheme.colorSecondary : theme.colorScheme.colorWarning,
                  size: iconSize,
                ),
                const SizedBox(width: margin),
                Text(
                  text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: condition ? theme.colorScheme.colorSecondary : theme.colorScheme.colorWarning,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
