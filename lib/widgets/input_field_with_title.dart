import 'package:flutter/material.dart';

import '../my_theme.dart';

class InputFieldWithTitle extends StatelessWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final Widget? widget;
  final bool isPassword;
  final bool isEnabled;

  const InputFieldWithTitle({
    Key? key,
    this.title,
    required this.hint,
    this.textEditingController,
    this.widget,
    required this.isPassword,
    required this.isEnabled,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != null
            ? Padding(
                padding: EdgeInsets.zero,
                child: Text(
                  title!,
                  style: TextStyle(
                    color: MyTheme.colorTextDark,
                    fontSize: MyTheme.textSizeLarge,
                  ),
                ),
              )
            : Container(),
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.only(left: 10),
          width: double.infinity,
          height: 45,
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
                  style: TextStyle(
                    fontSize: MyTheme.textSizeRegular,
                    color: isEnabled
                        ? MyTheme.colorTextDark
                        : MyTheme.colorLightGray,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: hintTextStyle,
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: MyTheme.colorBackground,
                        width: 0,
                      ),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: MyTheme.colorBackground,
                        width: 0,
                      ),
                    ),
                  ),
                ),
              ),
              widget != null
                  ? Container(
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
