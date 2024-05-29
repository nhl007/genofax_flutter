import 'package:flutter/material.dart';

import '../my_theme.dart';

class InputField extends StatefulWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final bool isPassword;
  final bool isPhone;
  final ValueChanged<String>? onTextChanged;
  final Widget? widget;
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
    this.widget,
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
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : Container(),
        Container(
          margin: widget.title != null
              ? EdgeInsets.only(
                  top: MyTheme.marginExtraSmall,
                )
              : EdgeInsets.zero,
          padding: const EdgeInsets.only(
            left: 12,
          ),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
            border: Border.all(
              color: MyTheme.colorSecondary,
              width: 0.5,
            ),
            color: widget.isEnabled ? MyTheme.white : MyTheme.colorDisabledBackground,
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
            cursorColor: MyTheme.colorTextDark,
            keyboardType: widget.isPhone ? TextInputType.number : TextInputType.text,
            controller: widget.textEditingController,
            style: textStyleSmall.copyWith(
              color: MyTheme.colorTextDark,
            ),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: hintTextStyle,
              border: InputBorder.none,
              suffixIcon: widget.isPassword
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                      child: GestureDetector(
                        onTap: _toggleObscured,
                        child: Icon(
                          _isObscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          size: 24,
                          color: MyTheme.colorHintText,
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
