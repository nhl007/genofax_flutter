import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/input_field_shell.dart';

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
    super.key,
    required this.hint,
    this.title,
    this.textEditingController,
    this.isPassword = false,
    this.isPhone = false,
    this.isEnabled = true,
    this.onTextChanged,
    this.borderColor,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  bool _isObscureText = true;

  void _toggleObscured() => setState(() => _isObscureText = !_isObscureText);

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color hintColor = theme.colorScheme.colorTextDisabled;

    return InputFieldShell(
      title: widget.title,
      isEnabled: widget.isEnabled,
      borderColor: widget.borderColor,
      child: TextFormField(
        onChanged: widget.onTextChanged,
        enabled: widget.isEnabled,
        autofocus: false,
        obscureText: widget.isPassword && _isObscureText,
        cursorColor: theme.colorScheme.colorTextBody,
        keyboardType:
            widget.isPhone ? TextInputType.number : TextInputType.text,
        controller: widget.textEditingController,
        style: theme.textTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: CommonTextStyle.bodyMedium.copyWith(color: hintColor),
          border: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: _toggleObscured,
                  tooltip: _isObscureText ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _isObscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 24,
                    color: hintColor,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
