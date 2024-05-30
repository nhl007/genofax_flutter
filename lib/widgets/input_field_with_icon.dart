import 'package:flutter/material.dart';

import '../my_theme.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != null
            ? Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(
                  title!,
                  style: TextStyle(
                    color: MyTheme.colorTextDark,
                    fontSize: MyTheme.textSizeRegular,
                  ),
                ),
              )
            : Container(),
        Container(
          margin: title != null
              ? EdgeInsets.only(
                  top: MyTheme.marginSmall,
                )
              : EdgeInsets.zero,
          padding: const EdgeInsets.only(
            left: 12,
          ),
          width: double.infinity,
          decoration: BoxDecoration(
            color: isEnabled ? MyTheme.white : MyTheme.colorDisabledBackground,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
            border: Border.all(
              color: MyTheme.colorSecondary,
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
                  cursorColor: MyTheme.colorTextDark,
                  controller: textEditingController,
                  keyboardType: isPhone ? TextInputType.number : TextInputType.text,
                  style: textStyleSmall,
                  decoration: InputDecoration(
                    hintText: hint,
                    border: InputBorder.none,
                    hintStyle: hintTextStyle,
                  ),
                ),
              ),
              widget != null
                  ? Container(
                      margin: EdgeInsets.only(
                        right: MyTheme.marginSmall,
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
