import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/input_field_shell.dart';

class InputFieldWithIcon extends StatelessWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final Widget? widget;
  final bool isPassword;
  final bool isEnabled;
  final bool isPhone;

  const InputFieldWithIcon({
    super.key,
    required this.hint,
    this.title,
    this.textEditingController,
    this.widget,
    this.isEnabled = true,
    this.isPassword = false,
    this.isPhone = false,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return InputFieldShell(
      title: title,
      isEnabled: isEnabled,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextFormField(
              enabled: isEnabled,
              readOnly: widget != null,
              autofocus: false,
              obscureText: isPassword,
              cursorColor: theme.colorScheme.colorTextBody,
              controller: textEditingController,
              keyboardType: isPhone ? TextInputType.number : TextInputType.text,
              style: theme.textTheme.bodyMedium,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                hintStyle: CommonTextStyle.bodyMedium.copyWith(
                  color: theme.colorScheme.colorTextDisabled,
                ),
              ),
            ),
          ),
          if (widget != null)
            Container(
              margin: const EdgeInsets.only(right: Dimens.marginSmall),
              child: widget,
            ),
        ],
      ),
    );
  }
}
