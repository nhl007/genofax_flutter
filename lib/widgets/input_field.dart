import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

import '../theme/style.dart';

class InputField extends StatefulWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final bool isPassword;
  final bool isPhone;
  final ValueChanged<String>? onTextChanged;
  final bool isEnabled;
  final Color? borderColor;

  const InputField({
    Key? key,
    this.title,
    required this.hint,
    this.textEditingController,
    this.isPassword = false,
    this.isPhone = false,
    this.isEnabled = true,
    this.onTextChanged,
    this.borderColor,
  }) : super(key: key);

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  bool _isObscureText = true;

  void _toggleObscured() {
    setState(() {
      _isObscureText = !_isObscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.colorTextDisabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: Text(
              widget.title!,
              style: theme.textTheme.titleSmall,
            ),
          ),
        Container(
          margin: widget.title != null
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
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
            border: Border.all(
              color: widget.borderColor ?? theme.colorScheme.colorTertiary,
              width: 0.5,
            ),
            color: widget.isEnabled ? theme.colorScheme.colorTextInverse : theme.colorScheme.colorBackgroundDisabled,
          ),
          child: TextFormField(
            onChanged: widget.onTextChanged,
            enabled: widget.isEnabled,
            autofocus: false,
            obscureText: widget.isPassword && _isObscureText,
            cursorColor: theme.colorScheme.colorTextBody,
            keyboardType: widget.isPhone ? TextInputType.number : TextInputType.text,
            controller: widget.textEditingController,
            style: theme.textTheme.bodyMedium,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: CommonTextStyle.bodyMedium.copyWith(color: textColor),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12.0,
              ),
              suffixIcon: widget.isPassword
                  ? GestureDetector(
                      onTap: _toggleObscured,
                      child: Icon(
                        _isObscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        size: 24,
                        color: textColor,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
