import 'package:flutter/material.dart';

import '../my_theme.dart';

class InputFieldLight extends StatefulWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final bool isPassword;
  final bool isPhone;
  final ValueChanged<String>? onTextChanged;

  const InputFieldLight({
    Key? key,
    this.title,
    required this.hint,
    this.textEditingController,
    this.isPassword = false,
    this.isPhone = false,
    this.onTextChanged,
  }) : super(key: key);

  @override
  State<InputFieldLight> createState() => _InputFieldLightState();
}

class _InputFieldLightState extends State<InputFieldLight> {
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
                  style: textStyleRegular.copyWith(color: MyTheme.white),
                ),
              )
            : Container(),
        Container(
          margin: widget.title != null ? EdgeInsets.only(top: MyTheme.marginSmall) : EdgeInsets.zero,
          padding: const EdgeInsets.only(left: 12),
          height: 45,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: MyTheme.colorBorder),
          ),
          child: TextFormField(
            onChanged: (value) {
              if (widget.onTextChanged != null) {
                widget.onTextChanged!(value);
              }
            },
            autofocus: false,
            obscureText: widget.isPassword && _isObscureText,
            cursorColor: Colors.white,
            keyboardType: widget.isPhone ? TextInputType.number : TextInputType.text,
            controller: widget.textEditingController,
            style: textStyleRegularLight,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: hintTextStyle.copyWith(color: MyTheme.colorHintTextDark),
              border: InputBorder.none,
              suffixIcon: widget.isPassword
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                      child: GestureDetector(
                        onTap: _toggleObscured,
                        child: Icon(
                          _isObscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          size: 24,
                          color: MyTheme.colorHintTextDark,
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
