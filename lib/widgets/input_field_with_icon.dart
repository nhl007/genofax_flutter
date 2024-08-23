import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

import '../theme/style.dart';

class InputFieldWithIcon extends StatelessWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final Widget? widget;
  final bool isPassword;
  final bool isEnabled;
  final bool isPhone;

  const InputFieldWithIcon({
    Key? key,
    this.title,
    required this.hint,
    this.textEditingController,
    this.widget,
    this.isEnabled = true,
    this.isPassword = false,
    this.isPhone = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != null
            ? Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(
                  title!,
                  style: theme.textTheme.titleSmall,
                ),
              )
            : Container(),
        Container(
          margin: title != null
              ? EdgeInsets.only(
                  top: ThemeColors.marginExtraSmall,
                )
              : EdgeInsets.zero,
          padding: const EdgeInsets.only(
            left: 12,
          ),
          height: 45,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isEnabled ? theme.colorScheme.colorTextInverse : theme.colorScheme.colorBackgroundDisabled,
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.5,
            ),
          ),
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
              widget != null
                  ? Container(
                      margin: EdgeInsets.only(
                        right: ThemeColors.marginSmall,
                      ),
                      child: widget,
                    )
                  : Container(),
            ],
          ),
        ),
      ],
    );
  }
}
