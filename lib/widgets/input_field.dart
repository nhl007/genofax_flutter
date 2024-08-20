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

  const InputField({
    Key? key,
    this.title,
    required this.hint,
    this.textEditingController,
    this.isPassword = false,
    this.isPhone = false,
    this.isEnabled = true,
    this.onTextChanged,
  }) : super(key: key);

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  final textFieldFocusNode = FocusNode();
  bool _isObscureText = true;

  void _toggleObscured() {
    setState(() {
      _isObscureText = !_isObscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.title != null
            ? Container(
                padding: const EdgeInsets.only(
                  left: 2,
                ),
                child: Text(
                  widget.title!,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              )
            : Container(),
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
              color: Theme.of(context).colorScheme.colorTertiary,
              width: 0.5,
            ),
            color: widget.isEnabled
                ? Theme.of(context).colorScheme.colorTextInverse
                : Theme.of(context).colorScheme.colorBackgroundDisabled,
          ),
          child: TextFormField(
            onChanged: (value) {
              if (widget.onTextChanged != null) {
                widget.onTextChanged!(value);
              }
            },
            enabled: widget.isEnabled,
            autofocus: false,
            obscureText: widget.isPassword && _isObscureText,
            cursorColor: Theme.of(context).colorScheme.colorTextBody,
            keyboardType: widget.isPhone ? TextInputType.number : TextInputType.text,
            controller: widget.textEditingController,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: CommonTextStyle.bodyMedium.copyWith(
                color: Theme.of(context).colorScheme.colorTextDisabled,
              ),
              border: InputBorder.none,
              suffixIcon: widget.isPassword
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                      child: GestureDetector(
                        onTap: _toggleObscured,
                        child: Icon(
                          _isObscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          size: 24,
                          color: Theme.of(context).colorScheme.colorTextDisabled,
                        ),
                      ),
                    )
                  : const SizedBox(
                      width: 0,
                      height: 0,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
