import 'package:flutter/material.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != null
            ? Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(
                  title!,
                  style: textStyleSmall,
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
            color: isEnabled ? ThemeColors.white : ThemeColors.colorDisabledBackground,
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
            border: Border.all(
              color: ThemeColors.colorSecondary,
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
                  cursorColor: ThemeColors.colorTextPrimary,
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
