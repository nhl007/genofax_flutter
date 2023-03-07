import 'package:flutter/material.dart';

import '../my_theme.dart';

class InputFieldLight extends StatelessWidget {
  final String? title;
  final String hint;
  final TextEditingController? textEditingController;
  final Widget? widget;
  final bool isPassword;

  const InputFieldLight(
      {Key? key,
      this.title,
      required this.hint,
      this.textEditingController,
      this.widget,
      required this.isPassword})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != null
            ? Text(
                title!,
                style: textStyleTitle,
              )
            : Container(),
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.only(left: 12),
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.white.withOpacity(.8)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  readOnly: widget != null,
                  autofocus: false,
                  obscureText: isPassword,
                  cursorColor: Colors.white,
                  controller: textEditingController,
                  style: textStyleNormalLight,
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
