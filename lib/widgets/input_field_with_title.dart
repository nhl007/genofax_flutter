import 'package:flutter/material.dart';

import '../my_theme.dart';

class InputFieldWithTitle extends StatelessWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final Widget? widget;
  final bool isPassword;
  final bool isEnabled;
  final bool isPhone;

  const InputFieldWithTitle({
    Key? key,
    this.title,
    required this.hint,
    this.textEditingController,
    this.widget,
    required this.isEnabled,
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
          height: 40,
          width: double.infinity,
          decoration: BoxDecoration(
            color: MyTheme.colorItemBackground,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: MyTheme.colorLightGray.withOpacity(.8)),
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
                  style: TextStyle(
                    fontSize: MyTheme.textSizeRegular,
                    color: isEnabled ? MyTheme.colorTextDark : MyTheme.colorHintTextDark,
                  ),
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
                        right: MyTheme.marginExtraSmall,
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
